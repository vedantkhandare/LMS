class Testimonial {
  final String id;
  final String name;
  final String role;
  final String company;
  final String message;
  final String avatar;
  final double rating;

  Testimonial({
    required this.id,
    required this.name,
    required this.role,
    required this.company,
    required this.message,
    required this.avatar,
    required this.rating,
  });

  factory Testimonial.fromJson(Map<String, dynamic> json) {
    return Testimonial(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      role: json['role'] ?? '',
      company: json['company'] ?? '',
      message: json['message'] ?? '',
      avatar: json['avatar'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'role': role,
      'company': company,
      'message': message,
      'avatar': avatar,
      'rating': rating,
    };
  }
}
