class Course {
  final String id;
  final String title;
  final String description;
  final String category;
  final String level;
  final double rating;
  final int students;
  final String thumbnail;
  final bool isBestSeller;
  final List<String> skills;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.level,
    required this.rating,
    required this.students,
    required this.thumbnail,
    this.isBestSeller = false,
    required this.skills,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      level: json['level'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      students: json['students'] ?? 0,
      thumbnail: json['thumbnail'] ?? '',
      isBestSeller: json['isBestSeller'] ?? false,
      skills: List<String>.from(json['skills'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'level': level,
      'rating': rating,
      'students': students,
      'thumbnail': thumbnail,
      'isBestSeller': isBestSeller,
      'skills': skills,
    };
  }
}
