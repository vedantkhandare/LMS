import 'package:flutter/material.dart';
import '../../controllers/home_controller.dart';
import '../../utils/app_theme.dart';

class TestimonialsSection extends StatelessWidget {
  final HomeController controller;

  const TestimonialsSection({Key? key, required this.controller})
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
          // Badge
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 12 : 16,
              vertical: isMobile ? 5 : 6,
            ),
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.primaryColor),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Success Stories',
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontSize: isMobile ? 11 : 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          SizedBox(height: isMobile ? 12 : 16),

          // Title
          Text(
            'Don\'t Just Take Our Word For It.',
            style: TextStyle(
              fontSize: isDesktop ? 32 : (isTablet ? 28 : 24),
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),

          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: TextStyle(
                fontSize: isDesktop ? 32 : (isTablet ? 28 : 24),
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
              children: const [
                TextSpan(
                  text: 'Hear From Our ',
                  style: TextStyle(color: AppTheme.primaryColor),
                ),
                TextSpan(text: 'Achievers'),
              ],
            ),
          ),

          SizedBox(height: isMobile ? 10 : 12),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 0 : 40),
            child: Text(
              'Join thousands of students who have transformed their careers\nthrough our platform',
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: isMobile ? 14 : 16,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          SizedBox(height: isMobile ? 32 : 48),

          // Testimonials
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
                  childAspectRatio: isDesktop ? 0.9 : (isTablet ? 0.85 : 1.0),
                ),
                itemCount: controller.testimonials.length,
                itemBuilder: (context, index) {
                  final testimonial = controller.testimonials[index];
                  return _TestimonialCard(
                    testimonial: testimonial,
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

class _TestimonialCard extends StatelessWidget {
  final dynamic testimonial;
  final bool isMobile;

  const _TestimonialCard({required this.testimonial, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quote Icon
            Container(
              width: isMobile ? 40 : 48,
              height: isMobile ? 40 : 48,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.format_quote,
                color: AppTheme.primaryColor,
                size: isMobile ? 24 : 28,
              ),
            ),

            SizedBox(height: isMobile ? 12 : 16),

            // Message
            Expanded(
              child: Text(
                testimonial.message,
                style: TextStyle(
                  fontSize: isMobile ? 13 : 14,
                  color: AppTheme.textSecondary,
                  height: 1.6,
                ),
                maxLines: 5,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            SizedBox(height: isMobile ? 12 : 16),

            // Rating
            Row(
              children: List.generate(
                5,
                (index) => Icon(
                  index < testimonial.rating ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: isMobile ? 14 : 16,
                ),
              ),
            ),

            SizedBox(height: isMobile ? 12 : 16),
            Divider(height: 1),
            SizedBox(height: isMobile ? 12 : 16),

            // Profile
            Row(
              children: [
                Container(
                  width: isMobile ? 40 : 48,
                  height: isMobile ? 40 : 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppTheme.primaryColor.withOpacity(0.3),
                      width: 2,
                    ),
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/testimonials/${testimonial.name.toLowerCase().replaceAll(' ', '_')}.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return CircleAvatar(
                          radius: isMobile ? 20 : 24,
                          backgroundColor: AppTheme.primaryColor.withOpacity(
                            0.2,
                          ),
                          child: Text(
                            testimonial.name[0],
                            style: TextStyle(
                              color: AppTheme.primaryColor,
                              fontWeight: FontWeight.bold,
                              fontSize: isMobile ? 16 : 18,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                SizedBox(width: isMobile ? 10 : 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        testimonial.name,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: isMobile ? 14 : 16,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '${testimonial.role} at ${testimonial.company}',
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: isMobile ? 11 : 13,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
