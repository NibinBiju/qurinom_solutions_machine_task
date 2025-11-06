class MessageModel {
  final String id;
  final String content;
  final String senderId;
  final String receiverId;
  final DateTime timestamp;

  MessageModel({
    required this.id,
    required this.content,
    required this.senderId,
    required this.receiverId,
    required this.timestamp,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) => MessageModel(
    id: json['_id'],
    content: json['content'],
    senderId: json['senderId'],
    receiverId: json['receiverId'],
    timestamp: DateTime.parse(json['timestamp']),
  );
}
