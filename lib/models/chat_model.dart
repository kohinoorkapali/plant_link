class ChatModel {
  final String name;
  final String lastMessage;
  final String time;
  final bool isUnread;

  const ChatModel({
    required this.name,
    required this.lastMessage,
    required this.time,
    this.isUnread = false,
  });
}
