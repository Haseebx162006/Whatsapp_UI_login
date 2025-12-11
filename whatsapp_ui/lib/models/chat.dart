class Chat {
  final String id;
  final String name;
  final String lastMessage;
  final String time;
  final String avatarUrl;
  final int unreadCount;
  final bool isOnline;
  final bool isPinned;

  Chat({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.avatarUrl,
    this.unreadCount = 0,
    this.isOnline = false,
    this.isPinned = false,
  });
}

class Message {
  final String id;
  final String content;
  final DateTime timestamp;
  final bool isMe;
  final MessageType type;
  final bool isRead;

  Message({
    required this.id,
    required this.content,
    required this.timestamp,
    required this.isMe,
    this.type = MessageType.text,
    this.isRead = false,
  });
}

enum MessageType {
  text,
  image,
  audio,
  video,
  document,
}

class Status {
  final String id;
  final String name;
  final String avatarUrl;
  final String time;
  final bool isViewed;
  final bool isMyStatus;

  Status({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.time,
    this.isViewed = false,
    this.isMyStatus = false,
  });
}

class Call {
  final String id;
  final String name;
  final String avatarUrl;
  final DateTime time;
  final CallType type;
  final CallStatus status;

  Call({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.time,
    required this.type,
    required this.status,
  });
}

enum CallType {
  voice,
  video,
}

enum CallStatus {
  incoming,
  outgoing,
  missed,
}
