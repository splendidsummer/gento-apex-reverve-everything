#pragma once

#include <optional>
#include <string>
#include <unordered_map>
#include <vector>

#include <pinocchio/multibody/data.hpp>
#include <pinocchio/multibody/model.hpp>
#include <pinocchio/spatial/se3.hpp>

namespace marvin_qp_controller
{

class WrapperKinematicsView
{
public:
  bool initialize(
    const std::string & scene_file,
    const std::string & package_path,
    const std::string & ik_tasks_file,
    const std::vector<std::string> & tracked_task_names,
    std::string * error_message = nullptr);
  bool sync_configuration(const std::vector<double> & positions);
  std::optional<pinocchio::SE3> frame_world_pose(const std::string & frame_name) const;
  std::optional<pinocchio::SE3> task_world_pose(const std::string & task_name) const;

private:
  struct VisualTaskConfig
  {
    std::string frame_name;
    pinocchio::SE3 offset{pinocchio::SE3::Identity()};
  };

  pinocchio::Model model_;
  pinocchio::Data data_{model_};
  pinocchio::Model::ConfigVectorType q_;
  std::unordered_map<std::string, VisualTaskConfig> task_configs_;
  bool initialized_{false};
};

}  // namespace marvin_qp_controller
