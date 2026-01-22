import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../utils/app_theme.dart';
import '../contact/contact_page.dart';
import '../courses/courses_page.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({Key? key}) : super(key: key);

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
      color: const Color(0xFF1A1A1A),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Footer Content
          Wrap(
            spacing: isDesktop ? 60 : (isTablet ? 40 : 30),
            runSpacing: isMobile ? 30 : 40,
            children: [
              // Company Info
              SizedBox(
                width: isDesktop ? 300 : (isMobile ? double.infinity : 250),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Link',
                          style: TextStyle(
                            fontSize: isMobile ? 20 : 24,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                        Text(
                          'code',
                          style: TextStyle(
                            fontSize: isMobile ? 20 : 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: isMobile ? 12 : 16),
                    Text(
                      'Empowering careers through quality education and industry-focused training.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: isMobile ? 13 : 14,
                        height: 1.6,
                      ),
                    ),
                    SizedBox(height: isMobile ? 20 : 24),
                    Text(
                      'Follow us',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: isMobile ? 14 : 16,
                      ),
                    ),
                    SizedBox(height: isMobile ? 10 : 12),
                    Row(
                      children: [
                        _SocialIcon(
                          FontAwesomeIcons.instagram,
                          isMobile,
                          'https://www.instagram.com/linkcode_technologies/',
                          'Instagram',
                        ),
                        SizedBox(width: isMobile ? 10 : 12),
                        _SocialIcon(
                          FontAwesomeIcons.linkedin,
                          isMobile,
                          'https://www.linkedin.com/company/linkcodetechnology/',
                          'LinkedIn',
                        ),
                        SizedBox(width: isMobile ? 10 : 12),
                        _SocialIcon(
                          FontAwesomeIcons.facebook,
                          isMobile,
                          null,
                          'Facebook',
                        ),
                        SizedBox(width: isMobile ? 10 : 12),
                        _SocialIcon(
                          FontAwesomeIcons.youtube,
                          isMobile,
                          null,
                          'YouTube',
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Contact
              SizedBox(
                width: isDesktop ? 250 : (isMobile ? double.infinity : 200),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Contact',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isMobile ? 16 : 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: isMobile ? 12 : 16),
                    _FooterLink(
                      Icons.location_on,
                      'Pune, Maharashtra, India',
                      isMobile,
                    ),
                    SizedBox(height: isMobile ? 10 : 12),
                    _FooterLink(Icons.email, 'info@linkcode.in', isMobile),
                    SizedBox(height: isMobile ? 10 : 12),
                    _FooterLink(Icons.phone, '+91 9876543210', isMobile),
                  ],
                ),
              ),

              // More Links
              SizedBox(
                width: isDesktop ? 200 : (isMobile ? double.infinity : 150),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'More Links',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isMobile ? 16 : 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: isMobile ? 12 : 16),
                    _TextLink('About Us', isMobile),
                    const SizedBox(height: 8),
                    _TextLink('Courses', isMobile),
                    const SizedBox(height: 8),
                    _TextLink('Placements', isMobile),
                    const SizedBox(height: 8),
                    _TextLink('Contact', isMobile),
                  ],
                ),
              ),

              // Stay Updated
              SizedBox(
                width: isDesktop ? 300 : (isMobile ? double.infinity : 250),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Stay Updated',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isMobile ? 16 : 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: isMobile ? 12 : 16),
                    Text(
                      'Get the latest course updates and offers',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: isMobile ? 13 : 14,
                      ),
                    ),
                    SizedBox(height: isMobile ? 12 : 16),
                    isMobile
                        ? Column(
                            children: [
                              TextField(
                                decoration: InputDecoration(
                                  hintText: 'Your email',
                                  hintStyle: const TextStyle(
                                    color: Colors.white54,
                                  ),
                                  filled: true,
                                  fillColor: Colors.white.withOpacity(0.1),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                ),
                                style: const TextStyle(color: Colors.white),
                              ),
                              const SizedBox(height: 8),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                  ),
                                  child: const Text('Subscribe'),
                                ),
                              ),
                            ],
                          )
                        : Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  decoration: InputDecoration(
                                    hintText: 'Your email',
                                    hintStyle: const TextStyle(
                                      color: Colors.white54,
                                    ),
                                    filled: true,
                                    fillColor: Colors.white.withOpacity(0.1),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide.none,
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                  ),
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.all(12),
                                  minimumSize: const Size(50, 50),
                                ),
                                child: const Text('Subscribe'),
                              ),
                            ],
                          ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: isMobile ? 30 : 40),
          const Divider(color: Colors.white24),
          SizedBox(height: isMobile ? 16 : 20),

          // Copyright
          Text(
            '© ${DateTime.now().year} Linkcode. All rights reserved.',
            style: TextStyle(
              color: Colors.white54,
              fontSize: isMobile ? 12 : 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  final bool isMobile;
  final String? url;
  final String name;

  const _SocialIcon(this.icon, this.isMobile, this.url, this.name);

  Future<void> _launchURL(BuildContext context) async {
    if (url == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$name coming soon!'),
          duration: const Duration(seconds: 2),
          backgroundColor: AppTheme.textSecondary,
        ),
      );
      return;
    }

    try {
      final Uri uri = Uri.parse(url!);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not open the link'),
              duration: Duration(seconds: 2),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error opening link: $e'),
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isMobile ? 36 : 40,
      height: isMobile ? 36 : 40,
      decoration: BoxDecoration(
        color: url != null
            ? AppTheme.primaryColor.withOpacity(0.2)
            : Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: url != null
            ? Border.all(
                color: AppTheme.primaryColor.withOpacity(0.5),
                width: 1,
              )
            : null,
      ),
      child: IconButton(
        icon: FaIcon(
          icon,
          color: url != null ? AppTheme.primaryColor : Colors.white70,
          size: isMobile ? 16 : 18,
        ),
        onPressed: () => _launchURL(context),
        padding: EdgeInsets.zero,
        tooltip: url != null ? 'Visit our $name' : '$name coming soon',
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isMobile;

  const _FooterLink(this.icon, this.text, this.isMobile);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.primaryColor, size: isMobile ? 14 : 16),
        SizedBox(width: isMobile ? 6 : 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white70,
              fontSize: isMobile ? 12 : 14,
            ),
          ),
        ),
      ],
    );
  }
}

class _TextLink extends StatelessWidget {
  final String text;
  final bool isMobile;

  const _TextLink(this.text, this.isMobile);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (text == 'Contact') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ContactPage()),
          );
        } else if (text == 'Courses') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CoursesPage()),
          );
        }
      },
      child: Text(
        text,
        style: TextStyle(color: Colors.white70, fontSize: isMobile ? 12 : 14),
      ),
    );
  }
}
