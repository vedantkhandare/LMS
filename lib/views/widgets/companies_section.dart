import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';

class CompaniesSection extends StatelessWidget {
  const CompaniesSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 1024;
    final isTablet = size.width > 768 && size.width <= 1024;
    final isMobile = size.width <= 768;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 80 : (isTablet ? 40 : 20),
        vertical: isDesktop ? 60 : (isTablet ? 50 : 40),
      ),
      color: const Color(0xFF2C2C2C),
      child: Column(
        children: [
          Text(
            'Our Students Hired',
            style: TextStyle(
              fontSize: isDesktop ? 28 : (isTablet ? 24 : 20),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: isMobile ? 6 : 8),

          Text(
            'By Leading Companies',
            style: TextStyle(
              fontSize: isDesktop ? 28 : (isTablet ? 24 : 20),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: isMobile ? 30 : 40),

          // Company Logos Grid
          Wrap(
            spacing: isDesktop ? 40 : (isTablet ? 30 : 20),
            runSpacing: isMobile ? 20 : 24,
            alignment: WrapAlignment.center,
            children: [
              _CompanyLogo('Google', isMobile),
              _CompanyLogo('Microsoft', isMobile),
              _CompanyLogo('TCS', isMobile),
              _CompanyLogo('Infosys', isMobile),
              _CompanyLogo('Amazon', isMobile),
              _CompanyLogo('Accenture', isMobile),
              _CompanyLogo('Wipro', isMobile),
              _CompanyLogo('Cognizant', isMobile),
            ],
          ),
        ],
      ),
    );
  }
}

class _CompanyLogo extends StatelessWidget {
  final String name;
  final bool isMobile;

  const _CompanyLogo(this.name, this.isMobile);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isMobile ? 110 : 140,
      height: isMobile ? 65 : 80,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Image.asset(
        'assets/images/companies/${name.toLowerCase()}_logo.png',
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Center(
            child: Text(
              name,
              style: TextStyle(
                fontSize: isMobile ? 15 : 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
          );
        },
      ),
    );
  }
}
