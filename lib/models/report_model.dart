class ReportModel {
  final String id;
  final String title;
  final String type;
  final String content;
  final String authorId;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String status;
  final Map<String, dynamic>? metadata;

  ReportModel({
    required this.id,
    required this.title,
    required this.type,
    required this.content,
    required this.authorId,
    required this.createdAt,
    this.updatedAt,
    required this.status,
    this.metadata,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return ReportModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      type: json['type'] ?? '',
      content: json['content'] ?? '',
      authorId: json['authorId'] ?? '',
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      status: json['status'] ?? 'draft',
      metadata: json['metadata'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'content': content,
      'authorId': authorId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'status': status,
      'metadata': metadata,
    };
  }

  ReportModel copyWith({
    String? id,
    String? title,
    String? type,
    String? content,
    String? authorId,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? status,
    Map<String, dynamic>? metadata,
  }) {
    return ReportModel(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      content: content ?? this.content,
      authorId: authorId ?? this.authorId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      status: status ?? this.status,
      metadata: metadata ?? this.metadata,
    );
  }
}