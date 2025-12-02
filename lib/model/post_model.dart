class Post {
  final int id;
  final String title;
  final String body;
  bool isRead;
  int remainingSeconds;
  bool isPaused;
  bool isVisible;

  Post({
    required this.id,
    required this.title,
    required this.body,
    this.isRead = false,
    this.remainingSeconds = 0,
    this.isPaused = false,
    this.isVisible = false,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      isRead: json['isRead'] ?? false,
      remainingSeconds: json['remainingSeconds'] ?? 0,
      isPaused: json['isPaused'] ?? false,
      isVisible: json['isVisible'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'isRead': isRead,
      'remainingSeconds': remainingSeconds,
      'isPaused': isPaused,
      'isVisible': isVisible,
    };
  }
}
