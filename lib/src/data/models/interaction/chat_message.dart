import '../member/member.dart';

class ChatMessage {
  final int id;
  final String text;
  final Member author;
  final DateTime createdAt;

  ChatMessage({
    required this.id,
    required this.text,
    required this.createdAt,
    required this.author,
  });

  bool isAuthor(int userId) {
    return author.id == userId;
  }
}
