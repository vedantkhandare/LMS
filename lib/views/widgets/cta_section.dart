import 'package:flutter/material.dart';
import '../../controllers/home_controller.dart';
import '../../utils/app_theme.dart';

class CTASection extends StatelessWidget {
  final HomeController controller;

  const CTASection({Key? key, required this.controller}) : super(key: key);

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
      child: Container(
        padding: EdgeInsets.all(isDesktop ? 60 : (isTablet ? 40 : 24)),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppTheme.primaryColor.withOpacity(0.1),
              AppTheme.secondaryColor.withOpacity(0.1),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
        ),
        child: Column(
          children: [
            // Avatars
            SizedBox(
              height: isMobile ? 40 : 50,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  for (int i = 0; i < 5; i++)
                    Positioned(
                      left:
                          MediaQuery.of(context).size.width / 2 -
                          (isMobile ? 80 : 100) +
                          (i * (isMobile ? 25.0 : 30.0)),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/testimonials/avatar_${i + 1}.png',
                            width: isMobile ? 36 : 46,
                            height: isMobile ? 36 : 46,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return CircleAvatar(
                                radius: isMobile ? 18 : 23,
                                backgroundColor: Colors.grey[300],
                                child: Text(
                                  String.fromCharCode(65 + i),
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.textPrimary,
                                    fontSize: isMobile ? 12 : 14,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            SizedBox(height: isMobile ? 20 : 24),

            // Title
            Text(
              'Ready to Start Learning?',
              style: TextStyle(
                fontSize: isDesktop ? 32 : (isTablet ? 28 : 24),
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: isMobile ? 10 : 12),

            // Subtitle
            Text(
              'Join thousands of learners already on their path to success',
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: isMobile ? 14 : 16,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: isMobile ? 24 : 32),

            // CTA Button
            ElevatedButton(
              onPressed: controller.onExploreCourses,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 32 : 48,
                  vertical: isMobile ? 16 : 20,
                ),
                backgroundColor: AppTheme.primaryColor,
              ),
              child: Text(
                'Explore Courses',
                style: TextStyle(fontSize: isMobile ? 16 : 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
