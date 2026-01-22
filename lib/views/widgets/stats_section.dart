import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';

class StatsSection extends StatefulWidget {
  const StatsSection({Key? key}) : super(key: key);

  @override
  State<StatsSection> createState() => _StatsSectionState();
}

class _StatsSectionState extends State<StatsSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _hasAnimated = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _checkVisibility() {
    if (!_hasAnimated) {
      _controller.forward();
      _hasAnimated = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 1024;
    final isTablet = size.width > 768 && size.width <= 1024;
    final isMobile = size.width <= 768;

    // Trigger animation when widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 80 : (isTablet ? 40 : 20),
        vertical: isDesktop ? 60 : (isTablet ? 50 : 40),
      ),
      color: Colors.white,
      child: Column(
        children: [
          // Trust Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(isMobile ? 10 : 12),
                decoration: BoxDecoration(
                  color: AppTheme.secondaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.verified,
                  color: AppTheme.secondaryColor,
                  size: isMobile ? 20 : 24,
                ),
              ),
              SizedBox(width: isMobile ? 10 : 12),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Trusted by thousands',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: isMobile ? 14 : 16,
                      ),
                    ),
                    Text(
                      'of learners across India',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: isMobile ? 12 : 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: isMobile ? 30 : 40),

          // Stats Grid
          Wrap(
            spacing: isDesktop ? 60 : (isTablet ? 40 : 30),
            runSpacing: isMobile ? 30 : 40,
            alignment: WrapAlignment.center,
            children: [
              _StatCard(
                targetValue: 5000,
                label: 'Students Placed',
                icon: Icons.school,
                color: AppTheme.primaryColor,
                isMobile: isMobile,
                animation: _animation,
                suffix: '+',
              ),
              _StatCard(
                targetValue: 60,
                label: 'Highest Package',
                icon: Icons.attach_money,
                color: AppTheme.secondaryColor,
                isMobile: isMobile,
                animation: _animation,
                suffix: ' LPA+',
              ),
              _StatCard(
                targetValue: 34000,
                label: 'Students Graduated',
                icon: Icons.emoji_events,
                color: Colors.orange,
                isMobile: isMobile,
                animation: _animation,
                suffix: '+',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final int targetValue;
  final String label;
  final IconData icon;
  final Color color;
  final bool isMobile;
  final Animation<double> animation;
  final String suffix;

  const _StatCard({
    required this.targetValue,
    required this.label,
    required this.icon,
    required this.color,
    required this.isMobile,
    required this.animation,
    this.suffix = '',
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: isMobile ? 140 : 180,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(isMobile ? 14 : 16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: isMobile ? 28 : 32),
          ),
          SizedBox(height: isMobile ? 10 : 12),
          AnimatedBuilder(
            animation: animation,
            builder: (context, child) {
              final currentValue = (targetValue * animation.value).toInt();
              String formattedValue;

              if (targetValue >= 1000) {
                formattedValue =
                    '${(currentValue / 1000).toStringAsFixed(currentValue >= 1000 ? 0 : 1)}${currentValue >= 1000 ? ',' : ''}${currentValue >= 1000 ? (currentValue % 1000).toString().padLeft(3, '0') : ''}';
              } else {
                formattedValue = currentValue.toString();
              }

              return Text(
                formattedValue + suffix,
                style: TextStyle(
                  fontSize: isMobile ? 26 : 32,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              );
            },
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: isMobile ? 12 : 14,
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
