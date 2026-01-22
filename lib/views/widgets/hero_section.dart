import 'package:flutter/material.dart';
import '../../controllers/home_controller.dart';
import '../../utils/app_theme.dart';

class HeroSection extends StatelessWidget {
  final HomeController controller;

  const HeroSection({Key? key, required this.controller}) : super(key: key);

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
      child: Column(
        children: [
          // Badge
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 12 : 16,
              vertical: isMobile ? 6 : 8,
            ),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Top IT Training Institute of Pune',
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontWeight: FontWeight.w600,
                fontSize: isMobile ? 10 : 12,
              ),
            ),
          ),

          SizedBox(height: isMobile ? 16 : 24),

          // Main Heading
          Text(
            'Launch Your IT Career with',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontSize: isDesktop ? 48 : (isTablet ? 36 : 24),
              height: 1.2,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: isMobile ? 4 : 8),

          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                'Top ',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontSize: isDesktop ? 48 : (isTablet ? 36 : 24),
                  height: 1.2,
                ),
              ),
              Text(
                'MNC ',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontSize: isDesktop ? 48 : (isTablet ? 36 : 24),
                  color: AppTheme.primaryColor,
                  height: 1.2,
                ),
              ),
              Text(
                'Opportunities',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontSize: isDesktop ? 48 : (isTablet ? 36 : 24),
                  height: 1.2,
                ),
              ),
            ],
          ),

          SizedBox(height: isMobile ? 12 : 16),

          // Subtitle
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 0 : (isTablet ? 40 : 80),
            ),
            child: Text(
              'Get Job-Ready with Industry-Focused Training Backed by Placement Support',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontSize: isMobile ? 14 : 16,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          SizedBox(height: isMobile ? 24 : 32),

          // CTA Buttons
          Wrap(
            spacing: isMobile ? 12 : 16,
            runSpacing: isMobile ? 12 : 16,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton(
                onPressed: controller.onBookDemo,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 24 : 32,
                    vertical: isMobile ? 14 : 16,
                  ),
                ),
                child: Text(
                  'Book Free Demo',
                  style: TextStyle(fontSize: isMobile ? 14 : 16),
                ),
              ),
              OutlinedButton(
                onPressed: controller.onExploreCourses,
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 24 : 32,
                    vertical: isMobile ? 14 : 16,
                  ),
                ),
                child: Text(
                  'Explore Courses',
                  style: TextStyle(fontSize: isMobile ? 14 : 16),
                ),
              ),
            ],
          ),

          SizedBox(height: isMobile ? 32 : 48),

          // Hero Image
          Container(
            constraints: BoxConstraints(
              maxWidth: isDesktop ? 900 : (isTablet ? 700 : double.infinity),
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
              child: Stack(
                children: [
                  // Hero Image - Replace with your image
                  AspectRatio(
                    aspectRatio: isMobile ? 4 / 3 : 16 / 9,
                    child: Image.asset(
                      'assets/images/hero/hero_banner.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        // Fallback placeholder if image not found
                        return Container(
                          color: Colors.grey[300],
                          child: Icon(
                            Icons.image,
                            size: isMobile ? 80 : 120,
                            color: Colors.grey,
                          ),
                        );
                      },
                    ),
                  ),

                  // Trust Badge
                  Positioned(
                    top: isMobile ? 12 : 16,
                    right: isMobile ? 12 : 16,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 12 : 16,
                        vertical: isMobile ? 6 : 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Text(
                        '14+ Years of Trust',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: isMobile ? 10 : 12,
                        ),
                      ),
                    ),
                  ),

                  // Student Success Badge
                  Positioned(
                    bottom: isMobile ? 12 : 16,
                    left: isMobile ? 12 : 16,
                    child: Container(
                      padding: EdgeInsets.all(isMobile ? 8 : 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Avatars - Replace with student images
                          SizedBox(
                            width: isMobile ? 45 : 60,
                            height: isMobile ? 24 : 30,
                            child: Stack(
                              children: [
                                for (int i = 0; i < 3; i++)
                                  Positioned(
                                    left: i * (isMobile ? 12.0 : 15.0),
                                    child: Container(
                                      width: isMobile ? 24 : 30,
                                      height: isMobile ? 24 : 30,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 2,
                                        ),
                                      ),
                                      child: ClipOval(
                                        child: Image.asset(
                                          'assets/images/testimonials/student_${i + 1}.png',
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                                return CircleAvatar(
                                                  radius: isMobile ? 10 : 12,
                                                  backgroundColor:
                                                      Colors.grey[300],
                                                );
                                              },
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          SizedBox(width: isMobile ? 6 : 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Success Stories',
                                style: TextStyle(
                                  fontSize: isMobile ? 9 : 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '5000+ Students',
                                style: TextStyle(
                                  fontSize: isMobile ? 8 : 9,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
