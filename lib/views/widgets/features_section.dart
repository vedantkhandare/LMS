import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 768;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 80 : 24,
        vertical: isDesktop ? 80 : 40,
      ),
      color: AppTheme.backgroundColor,
      child: Column(
        children: [
          // Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.primaryColor),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Why choose us?',
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Title
          const Text(
            'Redefining the',
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),

          RichText(
            text: const TextSpan(
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
              children: [
                TextSpan(text: 'Learning '),
                TextSpan(
                  text: 'Experience',
                  style: TextStyle(color: AppTheme.secondaryColor),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'A flexible learning platform built around your goals—\nTrusted by career-focused learners.',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 16),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 48),

          // Features Grid
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: isDesktop ? 4 : 2,
            mainAxisSpacing: 24,
            crossAxisSpacing: 24,
            childAspectRatio: isDesktop ? 0.9 : 0.85,
            children: const [
              _FeatureCard(
                icon: Icons.code,
                title: 'Real World Projects',
                description:
                    'Get hands-on experience by solving real-world challenges',
                color: Colors.blue,
              ),
              _FeatureCard(
                icon: Icons.business_center,
                title: 'Industry Ready',
                description: 'Learn skills aligned with current industry needs',
                color: Colors.orange,
              ),
              _FeatureCard(
                icon: Icons.people,
                title: 'Internships',
                description:
                    'Gain practical experience through our industry partners',
                color: Colors.purple,
              ),
              _FeatureCard(
                icon: Icons.live_tv,
                title: 'Live Classes',
                description: 'Engage with instructors and peers in real-time',
                color: Colors.red,
              ),
              _FeatureCard(
                icon: Icons.support_agent,
                title: 'Career Support',
                description:
                    'Get guidance for your job search and career growth',
                color: Colors.teal,
              ),
              _FeatureCard(
                icon: Icons.verified_user,
                title: 'Placement Support',
                description: 'Interview prep and job placement assistance',
                color: Colors.green,
              ),
              _FeatureCard(
                icon: Icons.star,
                title: 'Certified Mentors',
                description: 'Learn from industry professionals',
                color: Colors.amber,
              ),
              _FeatureCard(
                icon: Icons.laptop_mac,
                title: 'Hands-On Learning',
                description: 'Build real projects and portfolio',
                color: Colors.indigo,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),
            Expanded(
              child: Text(
                description,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.textSecondary,
                  height: 1.4,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
