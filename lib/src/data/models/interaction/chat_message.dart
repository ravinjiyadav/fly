

class ChatMessage {
  final int id;
  final String text;

  // final Member author;
  final bool author;
  final DateTime createdAt;
  final String? imageUrl; // Add an image URL field
  final String? doc; // Add an image URL field

  ChatMessage({
    required this.id,
    required this.text,
    required this.createdAt,
    required this.author,
    this.imageUrl,
    this.doc,
  });

// bool isAuthor(int userId) {
//   return author.id == userId;
// }
// bool isAuthor() {
//   return author;
// }
}
