import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:porttflolioo/Utils/constants.dart';
import 'package:porttflolioo/Utils/responsive.dart';
import 'package:url_launcher/url_launcher.dart';

import 'custom_button.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
      color: Theme.of(context).primaryColor.withOpacity(0.1),
      child: Responsive(
        mobile: _buildHeroContent(context, isMobile: true),
        tablet: _buildHeroContent(context, isMobile: false),
        desktop: Column(
          children: [
            Row(
              children: [
                // Expanded(child:),
            
                Expanded(
                  child: Image.asset(
                    "${(kDebugMode && kIsWeb) ? "" : "assets/"}images/profile.jpg",
                  ),
                ),
               
              ],
            ),
             Row(children: [Expanded(child:  _buildHeroContent(context, isMobile: false))],)
          ],
        ),
      ),
    );
  }
Widget _buildHeroContent(BuildContext context, {required bool isMobile}) {
  return AnimatedContainer(
    duration: const Duration(milliseconds: 800),
    padding: EdgeInsets.symmetric(
      vertical: isMobile ? 32 : 48,
      horizontal: isMobile ? 16 : 24,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Profile Image for Mobile with enhanced styling
        if (isMobile)
          Center(
            child: Container(
              margin: const EdgeInsets.only(bottom: 32),
              child: Stack(
                children: [
                  // Gradient background circle
                  Container(
                    width: 220,
                    height: 220,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          Theme.of(context).primaryColor.withOpacity(0.3),
                          Theme.of(context).primaryColor.withOpacity(0.1),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  // Profile image
                 Positioned(
  top: 10,
  left: 10,
  child: CircleAvatar(
    radius: 100, // Circle size
    backgroundColor: Colors.grey[300], // Background color
    child: ClipOval(
      child: Image.asset(
        "${(kDebugMode && kIsWeb) ? "" : "assets/"}images/profile.png",
        fit: BoxFit.cover, // Fill the circle
        width: 220,
        height: 220,
      ),
    ),
  ),
)

                ],
              ),
            ),
          ),

        // Animated greeting text
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 1000),
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset(0, 20 * (1 - value)),
              child: Opacity(
                opacity: value,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: Theme.of(context).primaryColor.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    '👋 Hello, I\'m',
                    style: TextStyle(
                      fontSize: isMobile ? 14 : 16,
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),
              ),
            );
          },
        ),

        const SizedBox(height: 16),

        // Enhanced Title with gradient text
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 1200),
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset(0, 30 * (1 - value)),
              child: Opacity(
                opacity: value,
                child: ShaderMask(
                  shaderCallback: (bounds) => LinearGradient(
                    colors: [
                      Theme.of(context).primaryColor,
                      Theme.of(context).primaryColor.withOpacity(0.8),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ).createShader(bounds),
                  child: Text(
                    kTitle,
                    style: kHeadingStyle.copyWith(
                      fontSize: isMobile ? 32 : 48,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            );
          },
        ),

        const SizedBox(height: 16),

        // Enhanced Subtitle with typing effect simulation
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 1500),
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset(0, 20 * (1 - value)),
              child: Opacity(
                opacity: value,
                child: Container(
                  padding: const EdgeInsets.only(left: 4),
                  child: Text(
                    kSubtitle,
                    style: kSubtitleStyle.copyWith(
                      fontSize: isMobile ? 16 : 20,
                      height: 1.6,
                      color: Theme.of(context).textTheme.bodyLarge?.color?.withOpacity(0.8),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            );
          },
        ),

        const SizedBox(height: 32),

        // Enhanced Buttons Row
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 1800),
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset(0, 20 * (1 - value)),
              child: Opacity(
                opacity: value,
                child: Wrap(
                  spacing: 16,
                  runSpacing: 12,
                  children: [
                    // Primary CTA Button
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        gradient: LinearGradient(
                          colors: [
                            Theme.of(context).primaryColor,
                            Theme.of(context).primaryColor.withOpacity(0.8),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(context).primaryColor.withOpacity(0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(30),
                          onTap: () {},
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 16,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.work_outline,
                                  color: Colors.white,
                                  size: isMobile ? 18 : 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'View Projects',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: isMobile ? 14 : 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Secondary CTA Button
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: Theme.of(context).primaryColor,
                          width: 2,
                        ),
                        color: Colors.transparent,
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(30),
                          onTap: () => launchUrl(Uri.parse(kWhatsApp)),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 16,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.chat_bubble_outline,
                                  color: Theme.of(context).primaryColor,
                                  size: isMobile ? 18 : 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Contact Me',
                                  style: TextStyle(
                                    color: Theme.of(context).primaryColor,
                                    fontWeight: FontWeight.w600,
                                    fontSize: isMobile ? 14 : 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),

        const SizedBox(height: 24),

        // Social Links or Stats (Optional Enhancement)
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 2000),
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Row(
                children: [
                  _buildStatCard(context, '50+', 'Projects', isMobile),
                  const SizedBox(width: 16),
                  _buildStatCard(context, '3+', 'Years Exp', isMobile),
                  const SizedBox(width: 16),
                  _buildStatCard(context, '100%', 'Satisfaction', isMobile),
                ],
              ),
            );
          },
        ),
      ],
    ),
  );
}

// Helper method for stat cards
Widget _buildStatCard(BuildContext context, String number, String label, bool isMobile) {
  return Container(
    padding: EdgeInsets.all(isMobile ? 12 : 16),
    decoration: BoxDecoration(
      color: Theme.of(context).cardColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: Theme.of(context).primaryColor.withOpacity(0.1),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      children: [
        Text(
          number,
          style: TextStyle(
            fontSize: isMobile ? 18 : 22,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: isMobile ? 10 : 12,
            color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}
}
