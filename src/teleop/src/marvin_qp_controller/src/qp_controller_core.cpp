#include "marvin_qp_controller/qp_controller_core.hpp"

#include <algorithm>
#include <cmath>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <limits>
#include <map>
#include <optional>
#include <regex>
#include <sstream>
#include <stdexcept>

#include <nlohmann/json.hpp>
#include <yaml-cpp/yaml.h>

#include <ament_index_cpp/get_package_share_directory.hpp>
#include <pinocchio/algorithm/center-of-mass.hpp>
#include <pinocchio/algorithm/crba.hpp>
#include <pinocchio/algorithm/frames.hpp>
#include <pinocchio/algorithm/geometry.hpp>
#include <pinocchio/algorithm/jacobian.hpp>
#include <pinocchio/algorithm/joint-configuration.hpp>
#include <pinocchio/algorithm/kinematics.hpp>
#include <pinocchio/collision/distance.hpp>
#include <pinocchio/parsers/mjcf.hpp>

extern "C" {
#include "api.h"
}

namespace fs = std::filesystem;

namespace marvin_qp_controller
{
namespace
{

constexpr double kLimitSentinel = 1.0e20;
constexpr double kGravity = 9.81;
constexpr double kMinComHeight = 0.1;

bool finite_limit(double value)
{
  return std::isfinite(value) && std::abs(value) < kLimitSentinel;
}

std::string read_file(const std::string & path)
{
  std::ifstream in(path);
  if (!in) {
    throw std::runtime_error("cannot open file: " + path);
  }
  std::stringstream ss;
  ss << in.rdbuf();
  return ss.str();
}

std::vector<double> parse_doubles(const std::string & text)
{
  std::vector<double> out;
  std::istringstream ss(text);
  double v;
  while (ss >> v) {
    out.push_back(v);
  }
  return out;
}

std::optional<std::vector<double>> parse_home_keyframe(const std::string & xml)
{
  static const std::regex key_re(R"re(<key\b[^>]*>)re");
  static const std::regex name_re(R"re(name\s*=\s*"home")re");
  static const std::regex qpos_re(R"re(qpos\s*=\s*"([^"]*)")re");
  for (auto it = std::sregex_iterator(xml.begin(), xml.end(), key_re); it != std::sregex_iterator();
    ++it)
  {
    const std::string tag = it->str();
    std::smatch m;
    if (std::regex_search(tag, name_re) && std::regex_search(tag, m, qpos_re)) {
      return parse_doubles(m[1].str());
    }
  }
  return std::nullopt;
}

struct GeomContactDefaults
{
  std::optional<int> contype;
  std::optional<int> conaffinity;
};

// MJCF geoms are "visual" when they cannot collide with anything (contype and
// conaffinity both 0, possibly inherited through <default class>/childclass);
// Pinocchio's COLLISION import keeps the others but names them "<body>_<k>"
// (k counts per body, not per document), so the MJCF names are recovered per body.
std::map<std::string, std::vector<std::string>> collision_geom_names_by_body(
  const std::string & raw_xml)
{
  static const std::regex comment_re(R"re(<!--[\s\S]*?-->)re");
  const std::string xml = std::regex_replace(raw_xml, comment_re, "");
  static const std::regex tag_re(R"re(<(/?)(default|worldbody|body|geom)\b([^>]*?)(/?)>)re");
  static const std::regex name_re(R"re(\bname\s*=\s*"([^"]*)")re");
  static const std::regex class_re(R"re(\bclass\s*=\s*"([^"]*)")re");
  static const std::regex childclass_re(R"re(\bchildclass\s*=\s*"([^"]*)")re");
  static const std::regex contype_re(R"re(\bcontype\s*=\s*"([^"]*)")re");
  static const std::regex conaff_re(R"re(\bconaffinity\s*=\s*"([^"]*)")re");
  auto attr = [](const std::string & tag, const std::regex & re) -> std::optional<std::string> {
      std::smatch m;
      if (std::regex_search(tag, m, re)) {
        return m[1].str();
      }
      return std::nullopt;
    };

  std::map<std::string, GeomContactDefaults> classes;
  std::vector<std::string> default_stack;
  std::map<std::string, std::vector<std::string>> names;
  std::vector<std::pair<std::string, std::string>> bodies{{"world", "main"}};
  for (auto it = std::sregex_iterator(xml.begin(), xml.end(), tag_re); it != std::sregex_iterator();
    ++it)
  {
    const auto & t = *it;
    const bool closing = t[1].length() > 0;
    const bool self_closing = t[4].length() > 0;
    const std::string kind = t[2].str();
    const std::string tag = t[3].str();
    if (kind == "default") {
      if (closing) {
        if (!default_stack.empty()) {
          default_stack.pop_back();
        }
      } else {
        const std::string cls = attr(tag, class_re).value_or(default_stack.empty() ? "main" : "");
        if (!default_stack.empty()) {
          classes[cls] = classes[default_stack.back()];
        }
        if (!self_closing) {
          default_stack.push_back(cls);
        }
      }
      continue;
    }
    if (kind == "worldbody") {
      continue;
    }
    if (kind == "body") {
      if (closing) {
        if (bodies.size() > 1) {
          bodies.pop_back();
        }
      } else if (!self_closing) {
        bodies.emplace_back(attr(tag, name_re).value_or(""),
          attr(tag, childclass_re).value_or(bodies.back().second));
      }
      continue;
    }
    const auto contype = attr(tag, contype_re);
    const auto conaffinity = attr(tag, conaff_re);
    if (!default_stack.empty()) {
      auto & d = classes[default_stack.back()];
      if (contype) {
        d.contype = std::stoi(*contype);
      }
      if (conaffinity) {
        d.conaffinity = std::stoi(*conaffinity);
      }
      continue;
    }
    const auto & d = classes[attr(tag, class_re).value_or(bodies.back().second)];
    const int ct = contype ? std::stoi(*contype) : d.contype.value_or(1);
    const int ca = conaffinity ? std::stoi(*conaffinity) : d.conaffinity.value_or(1);
    if (ct == 0 && ca == 0) {
      continue;
    }
    names[bodies.back().first].push_back(attr(tag, name_re).value_or(""));
  }
  return names;
}

pinocchio::SE3 se3_from_offset(const YAML::Node & node)
{
  pinocchio::SE3 out = pinocchio::SE3::Identity();
  if (!node || !node.IsSequence() || node.size() != 7) {
    return out;
  }
  out.translation() << node[0].as<double>(), node[1].as<double>(), node[2].as<double>();
  Eigen::Quaterniond quat(
    node[6].as<double>(), node[3].as<double>(), node[4].as<double>(), node[5].as<double>());
  if (quat.norm() < 1e-12) {
    quat = Eigen::Quaterniond::Identity();
  }
  out.rotation() = quat.normalized().toRotationMatrix();
  return out;
}

std::string resolve_scene_path(const std::string & scene_file)
{
  if (scene_file.empty()) {
    throw std::runtime_error("mink_scene_file is empty");
  }
  if (fs::path(scene_file).is_absolute()) {
    return scene_file;
  }
  const std::string share = ament_index_cpp::get_package_share_directory("marvin_description");
  return (fs::path(share) / "mjcf" / scene_file).string();
}

Eigen::Matrix3d skew(const Eigen::Vector3d & v)
{
  Eigen::Matrix3d m;
  m << 0.0, -v.z(), v.y(), v.z(), 0.0, -v.x(), -v.y(), v.x(), 0.0;
  return m;
}

}  // namespace

std::string resolve_qp_config_path(
  const std::string & package_path, const std::string & filename, const std::string & subdir)
{
  if (filename.empty()) {
    return filename;
  }
  if (fs::path(filename).is_absolute()) {
    return filename;
  }
  const fs::path base(package_path);
  std::vector<fs::path> candidates;
  if (!subdir.empty()) {
    candidates.push_back(base / "config" / subdir / filename);
  }
  candidates.push_back(base / "config" / filename);
  candidates.push_back(base / filename);
  for (const auto & c : candidates) {
    if (fs::exists(c)) {
      return c.string();
    }
  }
  return candidates.front().string();
}

std::string resolve_pinocchio_mjcf_model_file(const std::string & mjcf_file)
{
  const std::string xml = read_file(mjcf_file);
  static const std::regex body_re(R"re(<body\b)re");
  static const std::regex include_re(R"re(<include\s+file\s*=\s*"([^"]+)")re");
  std::smatch m;
  if (std::regex_search(xml, m, include_re)) {
    const fs::path included = fs::path(mjcf_file).parent_path() / m[1].str();
    if (fs::exists(included)) {
      return resolve_pinocchio_mjcf_model_file(included.string());
    }
  }
  if (!std::regex_search(xml, body_re)) {
    throw std::runtime_error("MJCF has no bodies and no resolvable <include>: " + mjcf_file);
  }
  return mjcf_file;
}

QpControllerCore::QpControllerCore(const Options & options)
: options_(options)
{
  if (!(options_.dt > 0.0)) {
    throw std::invalid_argument("QpControllerCore: dt must be positive");
  }
  load_model();
  load_limits();
  load_tasks();
  update_kinematics();
  anchor_tasks_to_configuration(false);
}

void QpControllerCore::load_model()
{
  const std::string scene = resolve_scene_path(options_.scene_file);
  const std::string model_file = resolve_pinocchio_mjcf_model_file(scene);

  model_ = pinocchio::Model();
  pinocchio::mjcf::buildModel(model_file, model_);
  data_ = pinocchio::Data(model_);

  home_q_ = pinocchio::neutral(model_);
  const std::string xml = read_file(model_file);
  auto home = parse_home_keyframe(xml);
  if (!home && model_file != scene) {
    home = parse_home_keyframe(read_file(scene));
  }
  if (home && static_cast<int>(home->size()) == model_.nq) {
    home_q_ = Eigen::Map<const Eigen::VectorXd>(home->data(), model_.nq);
  } else if (home) {
    std::cerr << "[WARN] home keyframe has " << home->size() << " values, model.nq = " << model_.nq
              << "; using neutral configuration\n";
  }
  q_ = home_q_;
  q_posture_ = home_q_;
  v_prev_ = Eigen::VectorXd::Zero(model_.nv);
  joint_hold_mask_.assign(model_.nv, false);

  collision_model_ = pinocchio::GeometryModel();
  pinocchio::mjcf::buildGeom(model_, model_file, pinocchio::COLLISION, collision_model_);
  const auto names = collision_geom_names_by_body(xml);
  std::map<std::string, std::size_t> seen;
  for (auto & geom : collision_model_.geometryObjects) {
    const std::string & body = model_.frames[geom.parentFrame].name;
    const std::size_t k = seen[body]++;
    const auto it = names.find(body);
    const std::string mjcf_name =
      (it != names.end() && k < it->second.size()) ? it->second[k] : std::string();
    // Pinocchio 3 names every collision geom "<body>_<k>"; Pinocchio 4 keeps the MJCF name
    // and falls back to "<body>Geom_<n>" for unnamed geoms.
    const std::string p4_prefix = body + "Geom_";
    const bool name_ok = geom.name == body + "_" + std::to_string(k) ||
      (!mjcf_name.empty() && geom.name == mjcf_name) ||
      (mjcf_name.empty() && geom.name.rfind(p4_prefix, 0) == 0 &&
      geom.name.size() > p4_prefix.size() &&
      geom.name.find_first_not_of("0123456789", p4_prefix.size()) == std::string::npos);
    if (!name_ok || it == names.end() || k >= it->second.size()) {
      throw std::runtime_error("cannot map Pinocchio collision geom '" + geom.name +
              "' back to an MJCF geom of body '" + body + "' in " + model_file);
    }
    if (!it->second[k].empty()) {
      geom.name = it->second[k];
    }
  }
  for (const auto & [body, list] : names) {
    if (seen[body] != list.size()) {
      throw std::runtime_error("body '" + body + "' has " + std::to_string(list.size()) +
              " MJCF collision geoms but Pinocchio loaded " + std::to_string(seen[body]) + " in " +
              model_file);
    }
  }

  if (!options_.collision_pairs_file.empty()) {
    const std::string path =
      resolve_qp_config_path(options_.package_path, options_.collision_pairs_file);
    const auto groups = load_collision_pair_groups(path);
    for (const auto & [lhs, rhs] : groups.groups) {
      for (const auto & a : lhs) {
        for (const auto & b : rhs) {
          if (!collision_model_.existGeometryName(a) || !collision_model_.existGeometryName(b)) {
            throw std::runtime_error("collision pair (" + a + ", " + b + ") from " + path +
                    " does not name a collision geom in " + model_file);
          }
          const auto ia = collision_model_.getGeometryId(a);
          const auto ib = collision_model_.getGeometryId(b);          if (ia != ib) {
            collision_model_.addCollisionPair(pinocchio::CollisionPair(ia, ib));
          }
        }
      }
    }
  }
  collision_data_ = std::make_unique<pinocchio::GeometryData>(collision_model_);
  for (auto & request : collision_data_->distanceRequests) {
    request.enable_nearest_points = true;
  }
}

QpControllerCore::CollisionPairGroups QpControllerCore::load_collision_pair_groups(
  const std::string & path)
{
  CollisionPairGroups out;
  std::ifstream in(path);
  if (!in) {
    std::cerr << "[WARN] collision_pairs file not found: " << path << "\n";
    return out;
  }
  const nlohmann::json root = nlohmann::json::parse(in);
  if (!root.contains("collision_pairs")) {
    return out;
  }
  for (const auto & pair : root.at("collision_pairs")) {
    if (!pair.is_array() || pair.size() != 2) {
      continue;
    }
    out.groups.emplace_back(
      pair[0].get<std::vector<std::string>>(), pair[1].get<std::vector<std::string>>());
  }
  return out;
}

void QpControllerCore::load_joint_indexed_values(
  const std::string & path, const std::string & key, std::vector<double> & out)
{
  out.assign(model_.nv, 0.0);
  if (path.empty()) {
    return;
  }
  std::ifstream in(path);
  if (!in) {
    std::cerr << "[WARN] joint value file not found: " << path << "\n";
    return;
  }
  const nlohmann::json root = nlohmann::json::parse(in);
  if (!root.contains(key) || !root.at(key).is_object()) {
    return;
  }
  for (const auto & [name, value] : root.at(key).items()) {
    if (!model_.existJointName(name)) {
      std::cerr << "[WARN] " << key << ": joint '" << name << "' not in model\n";
      continue;
    }
    const auto & joint = model_.joints[model_.getJointId(name)];
    for (int k = 0; k < joint.nv(); ++k) {
      out[joint.idx_v() + k] = value.get<double>();
    }
  }
}

void QpControllerCore::load_velocity_limits(const std::string & path)
{
  load_joint_indexed_values(path, "velocity_limits", velocity_limits_);
  load_joint_indexed_values(path, "acceleration_smoothing_costs", acceleration_smoothing_costs_);
  load_joint_indexed_values(path, "mechanical_energy_costs", nominal_mechanical_energy_costs_);
  mechanical_energy_costs_ = nominal_mechanical_energy_costs_;
}

void QpControllerCore::load_limits()
{
  const std::string path = options_.velocity_limits_file.empty() ?
    std::string() :
    resolve_qp_config_path(options_.package_path, options_.velocity_limits_file);
  load_velocity_limits(path);
  joint_velocity_limit_scales_.assign(model_.nv, 1.0);
}

void QpControllerCore::load_tasks()
{
  const std::string path = resolve_qp_config_path(options_.package_path, options_.ik_tasks_file);
  const YAML::Node root = YAML::LoadFile(path);
  tasks_.clear();
  task_by_name_.clear();
  com_kinematics_needed_ = false;

  for (const auto & node : root["tasks"]) {
    FrameTask task;
    task.name = node["name"].as<std::string>();
    task.type = node["type"] ? node["type"].as<std::string>() : std::string("frame");
    if (task.type == "com") {
      task.com = true;
      if (node["cost_xyz"]) {
        const auto c = node["cost_xyz"].as<std::vector<double>>();
        for (std::size_t i = 0; i < 3 && i < c.size(); ++i) {
          task.com_cost[i] = c[i];
        }
      }
      if (node["target"]) {
        const auto t = node["target"].as<std::vector<double>>();
        for (std::size_t i = 0; i < 3 && i < t.size(); ++i) {
          task.com_target[i] = t[i];
        }
      }
      com_kinematics_needed_ = true;
    } else {
      task.frame_name = node["frame_name"].as<std::string>();
      const auto fid = frame_id(task.frame_name);
      if (!fid) {
        throw std::runtime_error("ik task '" + task.name + "': frame '" + task.frame_name +
                "' not found");
      }
      task.frame_id = *fid;
      if (task.type == "relative_frame") {
        task.relative = true;
        task.root_name = node["root_name"].as<std::string>();
        const auto rid = frame_id(task.root_name);
        if (!rid) {
          throw std::runtime_error("ik task '" + task.name + "': root '" + task.root_name +
                  "' not found");
        }
        task.root_id = *rid;
      } else if (task.type != "frame") {
        throw std::runtime_error("ik task '" + task.name + "': unknown type '" + task.type + "'");
      }
      task.position_cost = node["position_cost"] ? node["position_cost"].as<double>() : 0.0;
      task.orientation_cost =
        node["orientation_cost"] ? node["orientation_cost"].as<double>() : 0.0;
      task.offset = se3_from_offset(node["offset_se3"]);
    }
    task.lm_damping = node["lm_damping"] ? node["lm_damping"].as<double>() : 1.0;
    task_by_name_[task.name] = tasks_.size();
    tasks_.push_back(task);
  }

  if (root["com_constraint"]) {
    load_com_constraint(root["com_constraint"]);
  }
}

void QpControllerCore::load_com_constraint(const YAML::Node & node)
{
  com_polygon_.clear();
  com_edge_normals_.clear();
  com_constraint_enabled_ = false;
  if (!node["polygon_xy"] || node["polygon_xy"].size() < 3) {
    return;
  }
  for (const auto & p : node["polygon_xy"]) {
    com_polygon_.emplace_back(p[0].as<double>(), p[1].as<double>());
  }
  double area2 = 0.0;
  for (std::size_t i = 0; i < com_polygon_.size(); ++i) {
    const auto & a = com_polygon_[i];
    const auto & b = com_polygon_[(i + 1) % com_polygon_.size()];
    area2 += a.x() * b.y() - b.x() * a.y();
  }
  if (area2 < 0.0) {
    std::reverse(com_polygon_.begin(), com_polygon_.end());
  }
  for (std::size_t i = 0; i < com_polygon_.size(); ++i) {
    const Eigen::Vector2d e = com_polygon_[(i + 1) % com_polygon_.size()] - com_polygon_[i];
    com_edge_normals_.push_back(Eigen::Vector2d(-e.y(), e.x()).normalized());
  }
  com_constraint_margin_ = node["margin"] ? node["margin"].as<double>() : 0.0;
  com_recovery_speed_ = node["recovery_speed"] ? node["recovery_speed"].as<double>() : 0.05;
  const std::string mode = node["mode"] ? node["mode"].as<std::string>() : std::string("com");
  com_constraint_mode_ = mode == "zmp" ? ComConstraintMode::kZmp : ComConstraintMode::kCom;
  zmp_velocity_filter_hz_ =
    node["zmp_velocity_filter_hz"] ? node["zmp_velocity_filter_hz"].as<double>() : 0.0;
  com_constraint_enabled_ = true;
  com_kinematics_needed_ = true;
}

std::optional<pinocchio::FrameIndex> QpControllerCore::frame_id(const std::string & name)
{
  if (!model_.existFrame(name)) {
    return std::nullopt;
  }
  return model_.getFrameId(name);
}

void QpControllerCore::update_kinematics()
{
  pinocchio::forwardKinematics(model_, data_, q_);
  pinocchio::computeJointJacobians(model_, data_, q_);
  pinocchio::updateFramePlacements(model_, data_);
  pinocchio::centerOfMass(model_, data_, q_, false);
  if (com_kinematics_needed_) {
    pinocchio::jacobianCenterOfMass(model_, data_, q_, false);
    com_jacobian_ = data_.Jcom;
  }
}

pinocchio::SE3 QpControllerCore::current_task_placement(const FrameTask & task) const
{
  const pinocchio::SE3 & frame = data_.oMf[task.frame_id];
  if (!task.relative) {
    return frame;
  }
  return data_.oMf[task.root_id].actInv(frame);
}

Eigen::MatrixXd QpControllerCore::frame_jacobian(pinocchio::FrameIndex fid)
{
  Eigen::MatrixXd J = Eigen::MatrixXd::Zero(6, model_.nv);
  pinocchio::getFrameJacobian(model_, data_, fid, pinocchio::LOCAL_WORLD_ALIGNED, J);
  return J;
}

Eigen::Matrix<double, 3, Eigen::Dynamic> QpControllerCore::point_jacobian(
  const pinocchio::GeometryObject & object, const Eigen::Vector3d & world_point)
{
  Eigen::MatrixXd J = Eigen::MatrixXd::Zero(6, model_.nv);
  pinocchio::getJointJacobian(model_, data_, object.parentJoint, pinocchio::WORLD, J);
  Eigen::Matrix<double, 3, Eigen::Dynamic> Jp =
    J.topRows<3>() - skew(world_point) * J.bottomRows<3>();
  return Jp;
}

void QpControllerCore::add_least_squares(
  Eigen::MatrixXd & H, Eigen::VectorXd & g, const Eigen::MatrixXd & J,
  const Eigen::VectorXd & desired, const Eigen::VectorXd & weights)
{
  const Eigen::MatrixXd WJ = weights.asDiagonal() * J;
  H.noalias() += J.transpose() * WJ;
  g.noalias() -= WJ.transpose() * desired;
}

void QpControllerCore::add_frame_task(FrameTask & task, Eigen::MatrixXd & H, Eigen::VectorXd & g)
{
  const double dt = options_.dt;
  if (task.com) {
    const Eigen::Vector3d desired = (task.com_target - data_.com[0]) / dt;
    Eigen::Vector3d weights;
    for (int i = 0; i < 3; ++i) {
      const double c = std::max(task.com_cost[i], 0.0);
      weights[i] = c * c;
    }
    add_least_squares(H, g, com_jacobian_, desired, weights);
    return;
  }

  const pinocchio::SE3 current = current_task_placement(task);
  Eigen::MatrixXd J = frame_jacobian(task.frame_id);
  if (task.relative) {
    J -= frame_jacobian(task.root_id);
  }

  Eigen::VectorXd desired(6);
  desired.head<3>() = (task.target.translation() - current.translation()) / dt;

  const Eigen::Matrix3d R_err = current.rotation().transpose() * task.target.rotation();
  Eigen::Quaterniond quat(R_err);
  if (quat.w() < 0.0) {
    quat.coeffs() *= -1.0;
  }
  const Eigen::Vector3d vec = quat.vec();
  const double vec_norm = vec.norm();
  const double angle = 2.0 * std::atan2(vec_norm, std::abs(quat.w()));
  Eigen::Vector3d rotvec = Eigen::Vector3d::Zero();
  if (angle >= 1e-9 && vec_norm > 0.0) {
    rotvec = (angle / vec_norm) * vec;
  }
  desired.tail<3>() = current.rotation() * rotvec / dt;

  const double wp = std::max(task.position_cost, 0.0);
  const double wo = std::max(task.orientation_cost, 0.0);
  Eigen::VectorXd weights(6);
  weights << wp * wp, wp * wp, wp * wp, wo * wo, wo * wo, wo * wo;

  if (task.lm_damping > 0.0) {
    double err2 = 0.0;
    for (int i = 0; i < 6; ++i) {
      const double e = dt * desired[i];
      err2 += weights[i] * e * e;
    }
    H.diagonal().array() += task.lm_damping * err2;
  }
  add_least_squares(H, g, J, desired, weights);
}

void QpControllerCore::build_constraints(Eigen::MatrixXd & CI, Eigen::VectorXd & ci0)
{
  const int nv = model_.nv;
  const double dt = options_.dt;
  std::vector<Eigen::VectorXd> rows;
  std::vector<double> offsets;
  auto add_constraint = [&](const Eigen::VectorXd & a, double c) {
      rows.push_back(a);
      offsets.push_back(c);
    };

  const double inf = std::numeric_limits<double>::infinity();
  for (int i = 0; i < nv; ++i) {
    double lo = -inf;
    double hi = inf;
    const bool locked = i >= locked_velocity_begin_ && i < locked_velocity_end_;
    const bool held = joint_hold_mask_[i];
    double vmax = velocity_limits_[i] * velocity_limit_scale_;
    if (locked || held) {
      lo = 0.0;
      hi = 0.0;
    } else if (vmax > 0.0) {
      if (i >= velocity_limit_scaled_begin_ && i < velocity_limit_scaled_end_) {
        vmax *= velocity_limit_range_scale_;
      }
      vmax *= joint_velocity_limit_scales_[i];
      lo = -vmax;
      hi = vmax;
    }
    if (i < model_.nq) {
      const double upper = model_.upperPositionLimit[i];
      const double lower = model_.lowerPositionLimit[i];
      if (finite_limit(upper)) {
        hi = std::min(hi, (upper - q_[i]) / dt);
      }
      if (finite_limit(lower)) {
        lo = std::max(lo, (lower - q_[i]) / dt);
      }
    }
    lo = std::min(lo, hi);
    Eigen::VectorXd e = Eigen::VectorXd::Zero(nv);
    if (std::isfinite(lo)) {
      e[i] = 1.0;
      add_constraint(e, -lo);
    }
    if (std::isfinite(hi)) {
      e[i] = -1.0;
      add_constraint(e, hi);
    }
  }

  add_collision_constraints(add_constraint);
  add_com_constraints(add_constraint);

  CI.resize(nv, static_cast<Eigen::Index>(rows.size()));
  ci0.resize(static_cast<Eigen::Index>(rows.size()));
  for (std::size_t k = 0; k < rows.size(); ++k) {
    CI.col(k) = rows[k];
    ci0[k] = offsets[k];
  }
}

template<typename AddConstraint>
void QpControllerCore::add_collision_constraints(AddConstraint add_constraint)
{
  if (collision_model_.collisionPairs.empty()) {
    return;
  }
  const double dt = options_.dt;
  pinocchio::updateGeometryPlacements(model_, data_, collision_model_, *collision_data_);
  for (std::size_t k = 0; k < collision_model_.collisionPairs.size(); ++k) {
    const auto & pair = collision_model_.collisionPairs[k];
    const auto & g1 = collision_model_.geometryObjects[pair.first];
    const auto & g2 = collision_model_.geometryObjects[pair.second];
    if (g1.disableCollision || g2.disableCollision) {
      continue;
    }
    const auto & result =
      pinocchio::computeDistance(collision_model_, *collision_data_, static_cast<pinocchio::PairIndex>(k));
    const double d = result.min_distance;
    if (d > options_.collision_detection_distance) {
      continue;
    }
    const Eigen::Vector3d p1 = result.nearest_points[0];
    const Eigen::Vector3d p2 = result.nearest_points[1];
    Eigen::Vector3d n = p2 - p1;
    const double norm = n.norm();
    if (norm < 1e-9) {
      continue;
    }
    n /= norm;
    const auto J1 = point_jacobian(g1, p1);
    const auto J2 = point_jacobian(g2, p2);
    const Eigen::VectorXd a = dt * ((J2 - J1).transpose() * n);
    add_constraint(a, d - options_.collision_minimum_distance);
  }
}

template<typename AddConstraint>
void QpControllerCore::add_com_constraints(AddConstraint add_constraint)
{
  if (!com_constraint_enabled_ || com_jacobian_.cols() != model_.nv) {
    return;
  }
  const double dt = options_.dt;
  const Eigen::Vector2d com_xy = data_.com[0].head<2>();
  const Eigen::MatrixXd Jxy = com_jacobian_.topRows<2>();
  const bool zmp = com_constraint_mode_ == ComConstraintMode::kZmp && com_vel_prev_valid_;
  const double h = std::max(data_.com[0].z(), kMinComHeight);
  for (std::size_t i = 0; i < com_polygon_.size(); ++i) {
    const Eigen::Vector2d & n = com_edge_normals_[i];
    const double d = (com_xy - com_polygon_[i]).dot(n) - com_constraint_margin_;
    const double recovery = std::max(d, -com_recovery_speed_ * dt);
    const Eigen::VectorXd nJ = Jxy.transpose() * n;
    add_constraint(dt * nJ, recovery);
    if (zmp) {
      const double bound =
        std::max(n.dot(com_vel_prev_) + kGravity * dt * d / h, -recovery / dt);
      add_constraint(-dt * nJ, dt * bound);
    }
  }
}

void QpControllerCore::reset_com_velocity_state()
{
  com_vel_prev_.setZero();
  com_vel_prev_valid_ = false;
  last_zmp_valid_ = false;
}

void QpControllerCore::update_com_velocity_state(const Eigen::VectorXd & v)
{
  if (com_jacobian_.cols() != model_.nv) {
    return;
  }
  const double dt = options_.dt;
  const Eigen::Vector2d vc = com_jacobian_.topRows<2>() * v;
  if (!com_vel_prev_valid_) {
    com_vel_prev_ = vc;
    com_vel_prev_valid_ = true;
    return;
  }
  const double h = data_.com[0].z() < kMinComHeight ? kMinComHeight : data_.com[0].z();
  last_zmp_ = data_.com[0].head<2>() - (vc - com_vel_prev_) * (h / kGravity) / dt;
  last_zmp_valid_ = true;
  double alpha = 1.0;
  if (zmp_velocity_filter_hz_ > 0.0) {
    const double tau = 1.0 / (2.0 * M_PI * zmp_velocity_filter_hz_);
    alpha = dt / (tau + dt);
  }
  com_vel_prev_ = (1.0 - alpha) * com_vel_prev_ + alpha * vc;
}

std::optional<Eigen::Vector3d> QpControllerCore::last_zmp() const
{
  if (!last_zmp_valid_) {
    return std::nullopt;
  }
  return Eigen::Vector3d(last_zmp_.x(), last_zmp_.y(), 0.0);
}

bool QpControllerCore::solve_qp(Eigen::VectorXd & v)
{
  update_kinematics();
  const int nv = model_.nv;
  const double dt = options_.dt;

  Eigen::MatrixXd H =
    Eigen::MatrixXd::Identity(nv, nv) * std::max(options_.qp_damping, 1e-9);
  Eigen::VectorXd g = Eigen::VectorXd::Zero(nv);
  H.diagonal().array() += options_.damping_cost * options_.damping_cost;

  for (int i = 0; i < nv; ++i) {
    const double c = acceleration_smoothing_costs_[i];
    if (c > 0.0) {
      H(i, i) += c * c;
      g[i] -= c * c * v_prev_[i];
    }
  }

  const bool any_mech = std::any_of(
    mechanical_energy_costs_.begin(), mechanical_energy_costs_.end(),
    [](double c) {return c > 0.0;});
  if (options_.kinetic_cost > 0.0 || any_mech) {
    pinocchio::crba(model_, data_, q_);
    Eigen::MatrixXd M = data_.M;
    M.triangularView<Eigen::StrictlyLower>() = M.transpose().triangularView<Eigen::StrictlyLower>();
    if (options_.kinetic_cost > 0.0) {
      H += (options_.kinetic_cost / (dt * dt)) * M;
    }
    for (int i = 0; i < nv; ++i) {
      if (mechanical_energy_costs_[i] > 0.0) {
        H(i, i) += mechanical_energy_costs_[i] / (dt * dt) * M(i, i);
      }
    }
  }

  if (model_.nq == model_.nv) {
    const double w = options_.posture_cost * options_.posture_cost;
    H.diagonal().array() += w;
    g -= w * (q_posture_ - q_) / dt;
  }

  for (auto & task : tasks_) {
    add_frame_task(task, H, g);
  }

  Eigen::MatrixXd CI;
  Eigen::VectorXd ci0;
  build_constraints(CI, ci0);

  if (options_.qp_solver != "daqp" && !warned_unknown_solver_) {
    std::cerr << "[WARN] qp_solver '" << options_.qp_solver
              << "' is not supported anymore, using daqp\n";
    warned_unknown_solver_ = true;
  }
  return solve_qp_daqp(H, g, CI, ci0, v);
}

bool QpControllerCore::solve_qp_daqp(
  Eigen::MatrixXd & H, Eigen::VectorXd & g,
  const Eigen::MatrixXd & CI, const Eigen::VectorXd & ci0, Eigen::VectorXd & v)
{
  const int nv = model_.nv;
  const double inf = DAQP_INF;
  // Unit-vector rows become simple bounds so locked joints (lo == hi) are
  // eliminated instead of entering the active set as opposing rows.
  std::vector<double> lb(nv, -inf), ub(nv, inf);
  std::vector<Eigen::Index> general;
  for (Eigen::Index k = 0; k < CI.cols(); ++k) {
    Eigen::Index idx;
    const double maxabs = CI.col(k).cwiseAbs().maxCoeff(&idx);
    const bool unit = maxabs > 0.0 && std::abs(std::abs(CI(idx, k)) - 1.0) < 1e-15 &&
      (CI.col(k).cwiseAbs().sum() - maxabs) == 0.0;
    if (unit) {
      if (CI(idx, k) > 0.0) {
        lb[idx] = std::max(lb[idx], -ci0[k]);
      } else {
        ub[idx] = std::min(ub[idx], ci0[k]);
      }
    } else {
      general.push_back(k);
    }
  }
  for (int i = 0; i < nv; ++i) {
    if (lb[i] > ub[i]) {
      lb[i] = ub[i];
    }
  }

  const int mg = static_cast<int>(general.size());
  const int m = nv + mg;
  Eigen::Matrix<double, Eigen::Dynamic, Eigen::Dynamic, Eigen::RowMajor> A(mg, nv);
  std::vector<double> blower(m), bupper(m);
  for (int i = 0; i < nv; ++i) {
    blower[i] = lb[i];
    bupper[i] = ub[i];
  }
  for (int r = 0; r < mg; ++r) {
    A.row(r) = CI.col(general[r]).transpose();
    blower[nv + r] = -ci0[general[r]];
    bupper[nv + r] = inf;
  }
  H = 0.5 * (H + H.transpose());

  std::vector<int> sense(m, 0);
  std::vector<double> x(nv, 0.0), lam(m, 0.0);
  DAQPProblem qp{};
  qp.n = nv;
  qp.m = m;
  qp.ms = nv;
  qp.H = H.data();
  qp.f = g.data();
  qp.A = mg > 0 ? A.data() : nullptr;
  qp.bupper = bupper.data();
  qp.blower = blower.data();
  qp.sense = sense.data();
  qp.break_points = nullptr;
  qp.nh = 0;
  qp.problem_type = 0;

  DAQPResult res{};
  res.x = x.data();
  res.lam = lam.data();
  daqp_quadprog(&res, &qp, nullptr);
  if (res.exitflag < 1) {
    return false;
  }
  v = Eigen::Map<Eigen::VectorXd>(x.data(), nv);
  return v.allFinite();
}

QpControllerCore::StepResult QpControllerCore::step()
{
  Eigen::VectorXd v = Eigen::VectorXd::Zero(model_.nv);
  if (!solve_qp(v)) {
    v_prev_.setZero();
    reset_com_velocity_state();
    return {false, {}};
  }
  v_prev_ = v;
  if (com_kinematics_needed_) {
    update_com_velocity_state(v);
  }
  q_ = pinocchio::integrate(model_, q_, v * options_.dt);
  return {true, std::vector<double>(q_.data(), q_.data() + q_.size())};
}

void QpControllerCore::anchor_tasks_to_configuration(bool anchor_com_target)
{
  update_kinematics();
  for (auto & task : tasks_) {
    if (task.com) {
      if (anchor_com_target || task.com_target.isZero(0.0)) {
        task.com_target = data_.com[0];
      }
      continue;
    }
    task.target = current_task_placement(task);
  }
}

void QpControllerCore::anchor_named_task_to_configuration(const std::string & name)
{
  const auto it = task_by_name_.find(name);
  if (it == task_by_name_.end()) {
    return;
  }
  update_kinematics();
  auto & task = tasks_[it->second];
  if (task.com) {
    task.com_target = data_.com[0];
  } else {
    task.target = current_task_placement(task);
  }
}

bool QpControllerCore::set_named_task_target(
  const std::string & name, const pinocchio::SE3 & world_target, bool apply_offset)
{
  const auto it = task_by_name_.find(name);
  if (it == task_by_name_.end()) {
    return false;
  }
  auto & task = tasks_[it->second];
  if (task.com) {
    task.com_target = world_target.translation();
    return true;
  }
  const pinocchio::SE3 X =
    task.relative ? data_.oMf[task.root_id].actInv(world_target) : world_target;
  task.target = apply_offset ? X * task.offset : X;
  return true;
}

bool QpControllerCore::set_named_task_relative_target(
  const std::string & name, const pinocchio::SE3 & relative_target)
{
  const auto it = task_by_name_.find(name);
  if (it == task_by_name_.end()) {
    return false;
  }
  auto & task = tasks_[it->second];
  if (!task.relative) {
    return false;
  }
  task.target = relative_target * task.offset;
  return true;
}

std::optional<std::string> QpControllerCore::task_root_name(const std::string & name) const
{
  const auto it = task_by_name_.find(name);
  if (it == task_by_name_.end()) {
    return std::nullopt;
  }
  return tasks_[it->second].root_name;
}

std::optional<std::string> QpControllerCore::task_frame_name(const std::string & name) const
{
  const auto it = task_by_name_.find(name);
  if (it == task_by_name_.end()) {
    return std::nullopt;
  }
  return tasks_[it->second].frame_name;
}

bool QpControllerCore::sync_configuration_from_positions(const std::vector<double> & positions)
{
  if (positions.empty()) {
    return false;
  }
  const std::size_t n = std::min<std::size_t>(positions.size(), model_.nq);
  for (std::size_t i = 0; i < n; ++i) {
    double value = positions[i];
    const double upper = model_.upperPositionLimit[i];
    const double lower = model_.lowerPositionLimit[i];
    if (finite_limit(upper)) {
      value = std::min(value, upper);
    }
    if (finite_limit(lower)) {
      value = std::max(value, lower);
    }
    q_[i] = value;
  }
  q_posture_ = q_;
  v_prev_.setZero();
  reset_com_velocity_state();
  update_kinematics();
  return true;
}

void QpControllerCore::set_velocity_limit_scale(double scale)
{
  velocity_limit_scale_ = std::clamp(scale, 0.0, 1.0);
}

double QpControllerCore::joint_velocity_limit(int index) const
{
  if (index < 0 || index >= static_cast<int>(velocity_limits_.size())) {
    return 0.0;
  }
  return velocity_limits_[index];
}

void QpControllerCore::set_joint_velocity_limit_scale(int index, double scale)
{
  if (index < 0 || index >= model_.nv) {
    return;
  }
  joint_velocity_limit_scales_[index] = std::clamp(scale, 0.0, 1.0);
  if (joint_velocity_limit_scales_[index] == 0.0) {
    v_prev_[index] = 0.0;
  }
}

void QpControllerCore::set_locked_velocity_range(int begin, int end)
{
  begin = std::clamp(begin, 0, model_.nv);
  end = std::clamp(end, begin, model_.nv);
  locked_velocity_begin_ = begin;
  locked_velocity_end_ = end;
  for (int i = begin; i < end; ++i) {
    v_prev_[i] = 0.0;
  }
}

void QpControllerCore::set_joint_hold_mask(
  const std::vector<bool> & mask, const std::vector<double> & positions)
{
  bool changed = false;
  for (int i = 0; i < model_.nv; ++i) {
    const bool hold = i < static_cast<int>(mask.size()) && mask[i];
    joint_hold_mask_[i] = hold;
    if (!hold) {
      continue;
    }
    if (i < model_.nq && i < static_cast<int>(positions.size())) {
      if (q_[i] != positions[i]) {
        changed = true;
      }
      q_[i] = positions[i];
      q_posture_[i] = positions[i];
    }
    v_prev_[i] = 0.0;
  }
  if (changed) {
    reset_com_velocity_state();
    update_kinematics();
  }
}

void QpControllerCore::set_locked_velocity_prefix(int count)
{
  set_locked_velocity_range(0, count);
}

void QpControllerCore::set_velocity_limit_range_scale(int begin, int end, double scale)
{
  begin = std::clamp(begin, 0, model_.nv);
  end = std::clamp(end, begin, model_.nv);
  velocity_limit_scaled_begin_ = begin;
  velocity_limit_scaled_end_ = end;
  velocity_limit_range_scale_ = std::clamp(scale, 0.0, 1.0);
  for (int i = begin; i < end; ++i) {
    v_prev_[i] = 0.0;
  }
}

void QpControllerCore::set_velocity_limit_prefix_scale(int count, double scale)
{
  set_velocity_limit_range_scale(0, count, scale);
}

void QpControllerCore::set_mechanical_energy_prefix_scale(int count, double scale)
{
  mechanical_energy_costs_ = nominal_mechanical_energy_costs_;
  const int n = std::clamp(count, 0, static_cast<int>(mechanical_energy_costs_.size()));
  const double s = std::max(scale, 0.0);
  for (int i = 0; i < n; ++i) {
    mechanical_energy_costs_[i] *= s;
  }
}

}  // namespace marvin_qp_controller
