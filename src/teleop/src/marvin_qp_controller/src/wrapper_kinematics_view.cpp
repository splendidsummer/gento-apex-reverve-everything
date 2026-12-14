#include "marvin_qp_controller/wrapper_kinematics_view.hpp"

#include <algorithm>
#include <exception>
#include <filesystem>

#include <yaml-cpp/yaml.h>

#include <ament_index_cpp/get_package_share_directory.hpp>
#include <pinocchio/algorithm/frames.hpp>
#include <pinocchio/algorithm/joint-configuration.hpp>
#include <pinocchio/algorithm/kinematics.hpp>
#include <pinocchio/parsers/mjcf.hpp>

#include "marvin_qp_controller/qp_controller_core.hpp"

namespace marvin_qp_controller
{

bool WrapperKinematicsView::initialize(
  const std::string & scene_file,
  const std::string & package_path,
  const std::string & ik_tasks_file,
  const std::vector<std::string> & tracked_task_names,
  std::string * error_message)
{
  initialized_ = false;
  task_configs_.clear();
  try {
    std::string scene = scene_file;
    if (!std::filesystem::path(scene).is_absolute()) {
      scene = (std::filesystem::path(
          ament_index_cpp::get_package_share_directory("marvin_description")) / "mjcf" / scene)
        .string();
    }
    model_ = pinocchio::Model();
    pinocchio::mjcf::buildModel(resolve_pinocchio_mjcf_model_file(scene), model_);
    data_ = pinocchio::Data(model_);
    q_ = pinocchio::neutral(model_);

    const YAML::Node root = YAML::LoadFile(resolve_qp_config_path(package_path, ik_tasks_file));
    for (const auto & node : root["tasks"]) {
      const std::string name = node["name"].as<std::string>();
      if (std::find(tracked_task_names.begin(), tracked_task_names.end(), name) ==
        tracked_task_names.end() || !node["frame_name"])
      {
        continue;
      }
      VisualTaskConfig cfg;
      cfg.frame_name = node["frame_name"].as<std::string>();
      if (node["offset_se3"] && node["offset_se3"].size() == 7) {
        const auto o = node["offset_se3"].as<std::vector<double>>();
        cfg.offset.translation() << o[0], o[1], o[2];
        cfg.offset.rotation() = Eigen::Quaterniond(o[6], o[3], o[4], o[5]).normalized()
          .toRotationMatrix();
      }
      if (!model_.existFrame(cfg.frame_name)) {
        continue;
      }
      task_configs_[name] = cfg;
    }
    pinocchio::forwardKinematics(model_, data_, q_);
    pinocchio::updateFramePlacements(model_, data_);
    initialized_ = true;
  } catch (const std::exception & e) {
    if (error_message) {
      *error_message = e.what();
    }
    return false;
  }
  return true;
}

bool WrapperKinematicsView::sync_configuration(const std::vector<double> & positions)
{
  if (!initialized_ || positions.empty()) {
    return false;
  }
  const std::size_t n = std::min<std::size_t>(positions.size(), model_.nq);
  for (std::size_t i = 0; i < n; ++i) {
    q_[i] = positions[i];
  }
  pinocchio::forwardKinematics(model_, data_, q_);
  pinocchio::updateFramePlacements(model_, data_);
  return true;
}

std::optional<pinocchio::SE3> WrapperKinematicsView::frame_world_pose(
  const std::string & frame_name) const
{
  if (!initialized_ || !model_.existFrame(frame_name)) {
    return std::nullopt;
  }
  return data_.oMf[model_.getFrameId(frame_name)];
}

std::optional<pinocchio::SE3> WrapperKinematicsView::task_world_pose(
  const std::string & task_name) const
{
  const auto it = task_configs_.find(task_name);
  if (!initialized_ || it == task_configs_.end()) {
    return std::nullopt;
  }
  return data_.oMf[model_.getFrameId(it->second.frame_name)] * it->second.offset;
}

}  // namespace marvin_qp_controller
