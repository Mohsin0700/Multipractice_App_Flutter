class PostModel {
  String? userId;
  String? id;
  String? title;
  String? body;
  PostModel({this.id, this.userId, this.title, this.body});

  PostModel.fromJson(Map<String, dynamic> json) {
    userId = json['userId'] ?? "No Id Found";
    id = json['id'] ?? "No Id Found";
    title = json['title'] ?? "No Title Found";
    body = json['body'] ?? "No Body Text Found";
  }

  Map<String, dynamic> toJson() {
    return {'userId': userId, 'id': id, 'title': title, 'body': body};
  }
}
