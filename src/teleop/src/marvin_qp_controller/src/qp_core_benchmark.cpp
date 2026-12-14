#include <chrono>
#include <cstdio>
#include <exception>
#include <string>

#include <ament_index_cpp/get_package_share_directory.hpp>

#include "marvin_qp_controller/qp_controller_core.hpp"
#include "marvin_qp_controller/wrapper_kinematics_view.hpp"

using marvin_qp_controller::QpControllerCore;
using marvin_qp_controller::WrapperKinematicsView;

int main(int argc, char ** argv)
{
  const std::string model = argc > 1 ? argv[1] : "luna_v3_680";
  const std::string scene = argc > 2 ? argv[2] : "Gento_Luna_v3_680/scene_teleop_luna_v3_680.xml";
  const int steps = argc > 3 ? std::stoi(argv[3]) : 1000;
  try {
    QpControllerCore::Options opt;
    opt.package_path = ament_index_cpp::get_package_share_directory("marvin_qp_controller");
    opt.scene_file = scene;
    opt.ik_tasks_file = model + "/ik_tasks.yaml";
    opt.collision_pairs_file = model + "/collision_pairs.json";
    opt.velocity_limits_file = model + "/velocity_limits.json";
    QpControllerCore core(opt);

    WrapperKinematicsView view;
    std::string err;
    if (!view.initialize(scene, opt.package_path, opt.ik_tasks_file, {"left_hand", "right_hand"},
      &err))
    {
      std::fprintf(stderr, "view init failed: %s\n", err.c_str());
      return 1;
    }
    std::vector<double> q(core.q().data(), core.q().data() + core.q().size());
    view.sync_configuration(q);
    const auto start = *view.task_world_pose("left_hand");
    std::printf("nq=%d nv=%d left_hand home=(%.3f %.3f %.3f) com=(%.3f %.3f %.3f)\n",
      core.model().nq, core.model().nv, start.translation().x(), start.translation().y(),
      start.translation().z(), core.com_position().x(), core.com_position().y(),
      core.com_position().z());

    pinocchio::SE3 goal = start;
    goal.translation() += Eigen::Vector3d(0.10, 0.05, 0.10);
    core.set_named_task_target("left_hand", goal, false);

    double total_us = 0.0;
    int failures = 0;
    for (int i = 0; i < steps; ++i) {
      const auto t0 = std::chrono::steady_clock::now();
      const auto r = core.step();
      total_us += std::chrono::duration<double, std::micro>(std::chrono::steady_clock::now() - t0)
        .count();
      if (!r.ok) {
        ++failures;
      }
    }
    q.assign(core.q().data(), core.q().data() + core.q().size());
    view.sync_configuration(q);
    const auto end = *view.task_world_pose("left_hand");
    const double err_m = (end.translation() - goal.translation()).norm();
    std::printf("steps=%d failures=%d avg_step=%.1f us final_err=%.4f m com=(%.3f %.3f %.3f)\n",
      steps, failures, total_us / steps, err_m, core.com_position().x(), core.com_position().y(),
      core.com_position().z());

    // Pull the left hand through the body centre line with and without collision
    // pairs; the constrained run must stop measurably short of the unconstrained one.
    pinocchio::SE3 inward = start;
    inward.translation() = Eigen::Vector3d(0.15, -0.10, start.translation().z() - 0.15);
    auto run_inward = [&](bool with_pairs) {
        QpControllerCore::Options o = opt;
        if (!with_pairs) {
          o.collision_pairs_file.clear();
        }
        QpControllerCore c(o);
        c.set_named_task_target("left_hand", inward, false);
        for (int i = 0; i < steps; ++i) {
          c.step();
        }
        std::vector<double> qc(c.q().data(), c.q().data() + c.q().size());
        view.sync_configuration(qc);
        return view.task_world_pose("left_hand")->translation().eval();
      };
    const Eigen::Vector3d free_end = run_inward(false);
    const Eigen::Vector3d coll_end = run_inward(true);
    const double gap = (free_end - coll_end).norm();
    std::printf("inward target=(%.3f %.3f %.3f) free_end=(%.3f %.3f %.3f) "
      "collision_end=(%.3f %.3f %.3f) gap=%.3f m\n",
      inward.translation().x(), inward.translation().y(), inward.translation().z(),
      free_end.x(), free_end.y(), free_end.z(), coll_end.x(), coll_end.y(), coll_end.z(), gap);
    return failures == 0 && err_m < 0.015 && gap > 0.01 ? 0 : 2;
  } catch (const std::exception & e) {
    std::fprintf(stderr, "error: %s\n", e.what());
    return 1;
  }
}
