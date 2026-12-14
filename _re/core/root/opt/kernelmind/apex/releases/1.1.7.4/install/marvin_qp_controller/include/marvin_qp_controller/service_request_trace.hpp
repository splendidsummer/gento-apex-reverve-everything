#pragma once

#include <cstdint>
#include <memory>
#include <string>

#include <rmw/types.h>

namespace marvin_qp_controller
{

// Identifies a ROS service request, not a node or process. Different clients in
// the same node can have different writer GUIDs; pair the GUID with the sequence.
inline std::string service_request_identity(
  const std::shared_ptr<rmw_request_id_t> & header)
{
  if (!header) {
    return "writer_guid=unavailable request_seq=unavailable";
  }
  constexpr char hex[] = "0123456789abcdef";
  std::string guid;
  guid.reserve(sizeof(header->writer_guid) * 2);
  for (const auto byte : header->writer_guid) {
    const auto value = static_cast<uint8_t>(byte);
    guid.push_back(hex[value >> 4]);
    guid.push_back(hex[value & 0x0f]);
  }
  return "writer_guid=" + guid + " request_seq=" + std::to_string(header->sequence_number);
}

}  // namespace marvin_qp_controller
