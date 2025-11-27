class News {
  String type;
  String image;
  String time;
  String date;
  int viewNumber;
  String title;
  String content;
  String? id; // Add id field for Firestore document ID

  News(
      this.type,
      this.image,
      this.time,
      this.date,
      this.viewNumber,
      this.title,
      this.content, {
        this.id,
      });

  // Factory constructor to create News from Firestore document
  factory News.fromFirestore(Map<String, dynamic> data, String documentId) {
    return News(
      data['type'] ?? '',
      data['image'] ?? '',
      data['time'] ?? '',
      data['date'] ?? '',
      data['viewNumber'] ?? 0,
      data['title'] ?? '',
      data['content'] ?? '',
      id: documentId,
    );
  }

  // Convert News to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'image': image,
      'time': time,
      'date': date,
      'viewNumber': viewNumber,
      'title': title,
      'content': content,
    };
  }
}