
root/opt/kernelmind/apex_tool/install/lib/dm_gripper_py/dm_motor_test:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000049050 <rclcpp::GenericTimer<DmGripperNode::DmGripperNode()::'lambda2'(), (void*)0>::execute_callback()>:
   49050:	stp    x29, x30, [sp, #-32]!
   49054:	mov    w1, #0
   49058:	mov    x29, sp
   4905c:	stp    x19, x20, [sp, #16]
   49060:	mov    x19, x0
   49064:	add    x20, x0, #48
   49068:	mov    x0, x20
   4906c:	bl     0x15290 <ros_trace_callback_start@plt>
   49070:	ldr    x0, [x19, #48]
   49074:	bl     0x486c0 <DmGripperNode::control_cycle()>
   49078:	mov    x0, x20
   4907c:	ldp    x19, x20, [sp, #16]
   49080:	ldp    x29, x30, [sp], #32
   49084:	b      0x15720 <ros_trace_callback_end@plt>
