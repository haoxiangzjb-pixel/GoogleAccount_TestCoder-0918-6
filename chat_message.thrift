namespace py chat

struct ChatMessage {
  1: required string id,
  2: required string sender_id,
  3: required string content,
  4: required i64 timestamp,
  5: optional string room_id
}