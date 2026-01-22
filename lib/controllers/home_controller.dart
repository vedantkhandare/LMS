import 'package:flutter/material.dart';
import '../models/course.dart';
import '../models/testimonial.dart';

class HomeController extends ChangeNotifier {
  bool _isLoading = false;
  List<Course> _featuredCourses = [];
  List<Testimonial> _testimonials = [];

  bool get isLoading => _isLoading;
  List<Course> get featuredCourses => _featuredCourses;
  List<Testimonial> get testimonials => _testimonials;

  HomeController() {
    _loadData();
  }

  Future<void> _loadData() async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call - Replace with actual API integration
    await Future.delayed(const Duration(seconds: 1));

    _featuredCourses = [
      Course(
        id: '1',
        title: 'Java Full-Stack Development',
        description: 'Master both frontend and backend development with Java',
        category: 'Development',
        level: 'Intermediate',
        rating: 4.8,
        students: 2341,
        thumbnail: '',
        isBestSeller: true,
        skills: ['Java', 'Spring Boot', 'React', 'MySQL'],
      ),
      Course(
        id: '2',
        title: 'Python Full-Stack Development',
        description:
            'Build complete web applications with Python and modern frameworks',
        category: 'Development',
        level: 'Beginner',
        rating: 4.9,
        students: 3567,
        thumbnail: '',
        isBestSeller: true,
        skills: ['Python', 'Django', 'PostgreSQL', 'React'],
      ),
      Course(
        id: '3',
        title: 'AWS Cloud Infrastructure',
        description: 'Learn cloud computing with Amazon Web Services',
        category: 'Cloud',
        level: 'Advanced',
        rating: 4.7,
        students: 1876,
        thumbnail: '',
        isBestSeller: true,
        skills: ['AWS', 'EC2', 'S3', 'Lambda'],
      ),
    ];

    _testimonials = [
      Testimonial(
        id: '1',
        name: 'Rahul Patil',
        role: 'Software Engineer',
        company: 'Tech Corp',
        message:
            'Linkcode gave me real projects and skills that helped me land my dream job. The instructors are amazing!',
        avatar: '',
        rating: 5.0,
      ),
      Testimonial(
        id: '2',
        name: 'Priya Sharma',
        role: 'Full Stack Developer',
        company: 'StartupXYZ',
        message:
            'I switched my career to tech thanks to Linkcode. The placement support and hands-on learning made all the difference.',
        avatar: '',
        rating: 5.0,
      ),
      Testimonial(
        id: '3',
        name: 'Amit Kumar',
        role: 'Cloud Engineer',
        company: 'CloudTech',
        message:
            'From zero coding knowledge to AWS certified! The journey was challenging but rewarding. Thank you Linkcode!',
        avatar: '',
        rating: 5.0,
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }

  void onBookDemo() {
    // Handle book demo action
    print('Book Demo clicked');
  }

  void onExploreCourses() {
    // Handle explore courses action
    print('Explore Courses clicked');
  }

  void onCourseClick(Course course) {
    // Handle course click
    print('Course clicked: ${course.title}');
  }

  Future<void> refresh() async {
    await _loadData();
  }
}
