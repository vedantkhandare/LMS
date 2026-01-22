import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';
import 'mobile_menu_sheet.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Logo
          Container(
            height: 100,
            width: 100,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
            child: Image.asset(
              'assets/images/hero/logo.png', // Change this path to your image
              fit: BoxFit.contain,
            ),
          ),

          const Spacer(),

          // Navigation Menu (for tablets/larger screens)
          if (MediaQuery.of(context).size.width > 768) ...[
            _NavLink('Home', true),
            const SizedBox(width: 24),
            _NavLink('Courses', false),
            const SizedBox(width: 24),
            _NavLink('Placements', false),
            const SizedBox(width: 24),
            _NavLink('About', false),
            const SizedBox(width: 32),

            // Auth Buttons
            TextButton(
              onPressed: () {},
              child: Text(
                'Log in',
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: const Text('Register'),
            ),
          ] else
            // Mobile Menu Icon
            IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                MobileMenuSheet.show(context);
              },
            ),
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  final String text;
  final bool isActive;

  const _NavLink(this.text, this.isActive);

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {},
      child: Text(
        text,
        style: TextStyle(
          color: isActive ? AppTheme.primaryColor : AppTheme.textPrimary,
          fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }
}
