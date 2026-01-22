import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import '../widgets/app_bar_widget.dart';
import '../widgets/footer_widget.dart';

class CoursesPage extends StatefulWidget {
  const CoursesPage({Key? key}) : super(key: key);

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {
  String selectedCategory = 'All';
  final List<String> categories = [
    'All',
    'Development',
    'Cloud',
    'Data Science',
    'Mobile',
    'DevOps',
  ];

  final List<Map<String, dynamic>> courses = [
    {
      'title': 'Java Full-Stack Development',
      'description':
          'Core & Advanced Java, Spring Boot, React +6 months Internship...',
      'duration': '6 Months',
      'rating': 4.8,
      'badge': 'Most Popular',
      'badgeColor': Color(0xFF00BFA5),
      'icon': '☕',
      'category': 'Development',
    },
    {
      'title': 'Python Full-Stack Development',
      'description': 'Django/FastAPI, React, Database + Live Project...',
      'duration': '6 Months',
      'rating': 4.8,
      'badge': 'In Demand',
      'badgeColor': Color(0xFF00BFA5),
      'icon': '🐍',
      'category': 'Development',
    },
    {
      'title': 'MEAN/MERN Stack Development',
      'description':
          'MongoDB, Express, React/Angular, Node.js + Portfolio Project...',
      'duration': '6 Months',
      'rating': 4.8,
      'badge': 'Full Stack',
      'badgeColor': Color(0xFF1E88E5),
      'icon': '⚡',
      'category': 'Development',
    },
    {
      'title': 'Mobile App Development',
      'description': 'Java, Kotlin, Android Studio+ app deployment...',
      'duration': '6 Months',
      'rating': 4.8,
      'badge': 'Mobile Dev',
      'badgeColor': Color(0xFF00BFA5),
      'icon': '📱',
      'category': 'Mobile',
    },
    {
      'title': 'DevOps Development',
      'description': 'CI/CD, Docker, Kubernetes, AWS deployment...',
      'duration': '6 Months',
      'rating': 4.8,
      'badge': 'High Salary',
      'badgeColor': Color(0xFF00BFA5),
      'icon': '🔄',
      'category': 'DevOps',
    },
    {
      'title': 'AWS Cloud Infrastructure',
      'description': 'AWS fundamental, serverless, cloude computing...',
      'duration': '6 Months',
      'rating': 4.8,
      'badge': 'Cloud Expert',
      'badgeColor': Color(0xFF1E88E5),
      'icon': '☁️',
      'category': 'Cloud',
    },
    {
      'title': 'Big Data Hadoop',
      'description': 'Hadoop Ecosystem, data processing, Analytics...',
      'duration': '6 Months',
      'rating': 4.8,
      'badge': 'Big Data',
      'badgeColor': Color(0xFF00BFA5),
      'icon': '🐘',
      'category': 'Data Science',
    },
    {
      'title': 'Blockchain Expert',
      'description': 'Smart contracts, decentralized apps, crypto...',
      'duration': '6 Months',
      'rating': 4.8,
      'badge': 'Future Tech',
      'badgeColor': Color(0xFF00BFA5),
      'icon': '⛓️',
      'category': 'Development',
    },
    {
      'title': 'DSA (Data Structure Algorithm)',
      'description': 'Algorithm, data structure + AI interview prep...',
      'duration': '4 Months',
      'rating': 4.8,
      'badge': 'Interview Prep',
      'badgeColor': Color(0xFF1E88E5),
      'icon': '🧮',
      'category': 'Development',
    },
    {
      'title': 'Data Analytics',
      'description': 'Python, SQL, PowerBI, + business analytics ...',
      'duration': '4 Months',
      'rating': 4.8,
      'badge': 'Analytics',
      'badgeColor': Color(0xFF00BFA5),
      'icon': '📊',
      'category': 'Data Science',
    },
    {
      'title': 'Data Science',
      'description': 'ML, Python, deep learning + real projects ...',
      'duration': '4 Months',
      'rating': 4.8,
      'badge': 'Future ready',
      'badgeColor': Color(0xFF00BFA5),
      'icon': '🤖',
      'category': 'Data Science',
    },
    {
      'title': 'Gen AI',
      'description': 'Generative AI, LLMs Prompt engineering...',
      'duration': '4 Months',
      'rating': 4.8,
      'badge': 'All Revolutions',
      'badgeColor': Color(0xFF1E88E5),
      'icon': '✨',
      'category': 'Data Science',
    },
  ];

  List<Map<String, dynamic>> get filteredCourses {
    if (selectedCategory == 'All') {
      return courses;
    }
    return courses
        .where((course) => course['category'] == selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 1024;
    final isTablet = size.width > 768 && size.width <= 1024;
    final isMobile = size.width <= 768;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // App Bar
            const AppBarWidget(),

            // Hero Section
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? 80 : (isTablet ? 40 : 20),
                vertical: isDesktop ? 80 : (isTablet ? 60 : 40),
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppTheme.primaryColor.withOpacity(0.1),
                    AppTheme.secondaryColor.withOpacity(0.05),
                  ],
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'Explore Our Courses',
                    style: TextStyle(
                      fontSize: isDesktop ? 48 : (isTablet ? 36 : 28),
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: isMobile ? 12 : 16),
                  Text(
                    'Industry-focused training programs designed to make you job-ready',
                    style: TextStyle(
                      fontSize: isMobile ? 14 : 16,
                      color: AppTheme.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Categories Filter
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? 80 : (isTablet ? 40 : 20),
                vertical: isMobile ? 16 : 24,
              ),
              color: Colors.white,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: categories.map((category) {
                    final isSelected = selectedCategory == category;
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: ChoiceChip(
                        label: Text(category),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            selectedCategory = category;
                          });
                        },
                        backgroundColor: Colors.grey[100],
                        selectedColor: AppTheme.primaryColor,
                        labelStyle: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : AppTheme.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            // Courses Grid
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? 80 : (isTablet ? 40 : 20),
                vertical: isDesktop ? 60 : (isTablet ? 50 : 40),
              ),
              color: AppTheme.backgroundColor,
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isDesktop ? 3 : (isTablet ? 2 : 1),
                  mainAxisSpacing: isMobile ? 20 : 24,
                  crossAxisSpacing: isMobile ? 20 : 24,
                  childAspectRatio: isDesktop ? 0.85 : (isTablet ? 0.8 : 1.1),
                ),
                itemCount: filteredCourses.length,
                itemBuilder: (context, index) {
                  final course = filteredCourses[index];
                  return _CourseCard(course: course, isMobile: isMobile);
                },
              ),
            ),

            // Footer
            const FooterWidget(),
          ],
        ),
      ),
    );
  }
}

class _CourseCard extends StatelessWidget {
  final Map<String, dynamic> course;
  final bool isMobile;

  const _CourseCard({required this.course, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Opening ${course['title']}...'),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: EdgeInsets.all(isMobile ? 16 : 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with Icon and Badge
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: isMobile ? 50 : 60,
                    height: isMobile ? 50 : 60,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      course['icon'],
                      style: TextStyle(fontSize: isMobile ? 24 : 30),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 10 : 12,
                      vertical: isMobile ? 4 : 6,
                    ),
                    decoration: BoxDecoration(
                      color: course['badgeColor'],
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      course['badge'],
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isMobile ? 10 : 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: isMobile ? 12 : 16),

              // Title
              Text(
                course['title'],
                style: TextStyle(
                  fontSize: isMobile ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              SizedBox(height: isMobile ? 8 : 10),

              // Description
              Text(
                course['description'],
                style: TextStyle(
                  fontSize: isMobile ? 12 : 13,
                  color: AppTheme.textSecondary,
                  height: 1.5,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),

              const Spacer(),

              // Rating
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    '${course['rating']}/5',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: isMobile ? 13 : 14,
                    ),
                  ),
                ],
              ),

              SizedBox(height: isMobile ? 12 : 16),

              // Duration and Learn More
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    course['duration'],
                    style: TextStyle(
                      color: AppTheme.secondaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: isMobile ? 13 : 14,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        'Learn more',
                        style: TextStyle(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: isMobile ? 13 : 14,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward,
                        color: AppTheme.primaryColor,
                        size: isMobile ? 14 : 16,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
