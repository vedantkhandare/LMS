import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';

class JourneySection extends StatelessWidget {
  const JourneySection({Key? key}) : super(key: key);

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
              'Student Journey',
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Title
          RichText(
            textAlign: TextAlign.center,
            text: const TextSpan(
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
              children: [
                TextSpan(text: 'From Learning to '),
                TextSpan(
                  text: 'Career Success',
                  style: TextStyle(color: AppTheme.secondaryColor),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'A step-by-step journey with LinKcode',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 16),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 48),

          // Journey Steps
          Wrap(
            spacing: isDesktop ? 40 : 20,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: const [
              _JourneyStep(
                number: '01',
                title: 'Foundations',
                description:
                    'Start with the basics and build a strong foundation in your chosen field',
                color: Colors.blue,
              ),
              _JourneyStep(
                number: '02',
                title: 'Skill Building',
                description:
                    'Master in-demand skills through hands-on projects and real-world scenarios',
                color: Colors.purple,
              ),
              _JourneyStep(
                number: '03',
                title: 'Experience',
                description:
                    'Apply your knowledge with internships and live project opportunities',
                color: Colors.orange,
              ),
              _JourneyStep(
                number: '04',
                title: 'Career Support',
                description:
                    'Get placement support, interview prep, and job opportunities',
                color: Colors.green,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _JourneyStep extends StatelessWidget {
  final String number;
  final String title;
  final String description;
  final Color color;

  const _JourneyStep({
    required this.number,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      child: Column(
        children: [
          // Number Badge
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Title
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 8),

          // Description
          Text(
            description,
            style: const TextStyle(fontSize: 14, color: AppTheme.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
