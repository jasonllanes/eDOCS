class Document {
  final int? id;
  final String title;
  final String url;
  final String description;
  final List<String> tags;

  Document({
    this.id,
    required this.title,
    required this.url,
    required this.description,
    required this.tags,
  });

  factory Document.fromJson(Map<String, dynamic> json) {
    return Document(
      id: json['id'],
      title: json['title'],
      url: json['url'],
      description: json['description'],
      tags: List<String>.from(json['tags'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'url': url,
      'description': description,
      'tags': tags,
    };
  }

  Document copyWith({
    int? id,
    String? title,
    String? url,
    String? description,
    List<String>? tags,
  }) {
    return Document(
      id: id ?? this.id,
      title: title ?? this.title,
      url: url ?? this.url,
      description: description ?? this.description,
      tags: tags ?? this.tags,
    );
  }
}
