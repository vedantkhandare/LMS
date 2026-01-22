import 'package:flutter/material.dart';
import '../../controllers/home_controller.dart';
import '../../utils/app_theme.dart';
import '../courses/courses_page.dart';

class LearningPathsSection extends StatelessWidget {
  final HomeController controller;

  const LearningPathsSection({Key? key, required this.controller})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 1024;
    final isTablet = size.width > 768 && size.width <= 1024;
    final isMobile = size.width <= 768;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 80 : (isTablet ? 40 : 20),
        vertical: isDesktop ? 80 : (isTablet ? 60 : 40),
      ),
      color: Colors.white,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Featured Learning Paths',
                  style: TextStyle(
                    fontSize: isDesktop ? 28 : (isTablet ? 24 : 20),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CoursesPage(),
                    ),
                  );
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'View all',
                      style: TextStyle(fontSize: isMobile ? 13 : 14),
                    ),
                    Icon(Icons.arrow_forward, size: isMobile ? 14 : 16),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: isMobile ? 24 : 32),

          // Courses List
          AnimatedBuilder(
            animation: controller,
            builder: (context, _) {
              if (controller.isLoading) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isDesktop ? 3 : (isTablet ? 2 : 1),
                  mainAxisSpacing: isMobile ? 20 : 24,
                  crossAxisSpacing: isMobile ? 20 : 24,
                  childAspectRatio: isDesktop ? 0.75 : (isTablet ? 0.8 : 1.0),
                ),
                itemCount: controller.featuredCourses.length,
                itemBuilder: (context, index) {
                  final course = controller.featuredCourses[index];
                  return _CourseCard(
                    course: course,
                    onTap: () => controller.onCourseClick(course),
                    isMobile: isMobile,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CourseCard extends StatelessWidget {
  final dynamic course;
  final VoidCallback onTap;
  final bool isMobile;

  const _CourseCard({
    required this.course,
    required this.onTap,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Course Image
            Stack(
              children: [
                Container(
                  height: isMobile ? 120 : 140,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/courses/${course.title.toLowerCase().replaceAll(' ', '_')}.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: Icon(
                          Icons.image,
                          size: isMobile ? 40 : 50,
                          color: Colors.grey,
                        ),
                      );
                    },
                  ),
                ),
                if (course.isBestSeller)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 8 : 10,
                        vertical: isMobile ? 3 : 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.secondaryColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'BEST SELLER',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: isMobile ? 8 : 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            Expanded(
              child: Padding(
                padding: EdgeInsets.all(isMobile ? 10 : 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Course Title
                    Text(
                      course.title,
                      style: TextStyle(
                        fontSize: isMobile ? 14 : 16,
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    SizedBox(height: isMobile ? 4 : 6),

                    // Description
                    Text(
                      course.description,
                      style: TextStyle(
                        fontSize: isMobile ? 11 : 12,
                        color: AppTheme.textSecondary,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const Spacer(),

                    // Rating and Students
                    Padding(
                      padding: EdgeInsets.only(top: isMobile ? 6 : 8),
                      child: Row(
                        children: [
                          Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: isMobile ? 12 : 14,
                          ),
                          SizedBox(width: isMobile ? 2 : 3),
                          Text(
                            '${course.rating}',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: isMobile ? 11 : 12,
                            ),
                          ),
                          SizedBox(width: isMobile ? 10 : 12),
                          Icon(
                            Icons.people,
                            color: AppTheme.textSecondary,
                            size: isMobile ? 12 : 14,
                          ),
                          SizedBox(width: isMobile ? 2 : 3),
                          Flexible(
                            child: Text(
                              '${course.students}',
                              style: TextStyle(
                                color: AppTheme.textSecondary,
                                fontSize: isMobile ? 11 : 12,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: isMobile ? 6 : 8),

                    // Skills
                    Wrap(
                      spacing: isMobile ? 3 : 4,
                      runSpacing: isMobile ? 3 : 4,
                      children: course.skills.take(3).map<Widget>((skill) {
                        return Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: isMobile ? 5 : 6,
                            vertical: isMobile ? 2 : 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            skill,
                            style: TextStyle(
                              fontSize: isMobile ? 9 : 10,
                              color: AppTheme.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
