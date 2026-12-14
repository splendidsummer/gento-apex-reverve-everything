#ifndef ZY_GRIPPER_PY__ZY_DRIVER_H_
#define ZY_GRIPPER_PY__ZY_DRIVER_H_

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct
{
  float position;
  float velocity;
  float force;
  uint8_t state;
  uint8_t error;
  bool received;
} zy_motor_state_t;

typedef struct
{
  int fd;
  uint32_t motor_id;
  zy_motor_state_t state;
} zy_channel_t;

void zy_encode_command(
  float position_ratio, float velocity_ratio, float force_ratio,
  float acceleration_ratio, float deceleration_ratio, uint8_t payload[8]);
bool zy_decode_feedback(
  uint32_t can_id, const uint8_t * payload, uint8_t dlc,
  uint32_t motor_id, zy_motor_state_t * state);

int zy_channel_open(zy_channel_t * channel, const char * interface_name, uint32_t motor_id);
void zy_channel_close(zy_channel_t * channel);
int zy_channel_send(
  zy_channel_t * channel, float position_ratio, float velocity_ratio,
  float force_ratio, float acceleration_ratio, float deceleration_ratio);
int zy_channel_receive(zy_channel_t * channel, size_t max_frames);

#ifdef __cplusplus
}
#endif

#endif  // ZY_GRIPPER_PY__ZY_DRIVER_H_
