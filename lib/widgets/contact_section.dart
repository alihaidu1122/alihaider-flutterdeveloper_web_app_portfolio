import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:porttflolioo/Utils/constants.dart';
import 'package:url_launcher/url_launcher.dart';
import 'custom_button.dart';
import 'section_title.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _pulseController;
  late List<Animation<double>> _contactAnimations;
  late List<Animation<double>> _socialAnimations;
  late Animation<double> _titleAnimation;

  final List<ContactInfo> _contactDetails = [
    ContactInfo(
      icon: Icons.email_outlined,
      title: 'Email',
      subtitle: kEmail,
      value: kEmail,
      action: () => launchUrl(Uri.parse('mailto:$kEmail')),
    ),
    ContactInfo(
      icon: Icons.phone_outlined,
      title: 'Phone',
      subtitle: kPhone,
      value: kPhone,
      action: () => launchUrl(Uri.parse('tel:$kPhone')),
    ),
    ContactInfo(
      icon: Icons.location_on_outlined,
      title: 'Location',
      subtitle: kLocation,
      value: kLocation,
      action: () => launchUrl(Uri.parse('https://maps.google.com/?q=$kLocation')),
    ),
  ];

  final List<SocialLink> _socialLinks = [
    SocialLink(
      icon: Icons.chat_bubble_outline,
      title: 'WhatsApp',
      subtitle: 'Let\'s chat instantly',
      color: const Color(0xFF25D366),
      url: kWhatsApp,
    ),
    SocialLink(
      icon: Icons.work_outline,
      title: 'LinkedIn',
      subtitle: 'Professional network',
      color: const Color(0xFF0A66C2),
      url: kLinkedIn,
    ),
    SocialLink(
      icon: Icons.code,
      title: 'GitHub',
      subtitle: 'View my repositories',
      color: const Color(0xFF333333),
      url: kGitHub,
    ),
    SocialLink(
      icon: Icons.star_outline,
      title: 'Fiverr',
      subtitle: 'Hire me for projects',
      color: const Color(0xFF1DBF73),
      url: kFiverr,
    ),
  ];

  @override
  void initState() {
    super.initState();
    
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _titleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.3, curve: Curves.easeOutBack),
    ));

    // Contact info animations
    _contactAnimations = List.generate(_contactDetails.length, (index) {
      return Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: _animationController,
        curve: Interval(
          0.2 + (index * 0.1),
          0.6 + (index * 0.1),
          curve: Curves.elasticOut,
        ),
      ));
    });

    // Social links animations
    _socialAnimations = List.generate(_socialLinks.length, (index) {
      return Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: _animationController,
        curve: Interval(
          0.5 + (index * 0.1),
          0.9 + (index * 0.1),
          curve: Curves.elasticOut,
        ),
      ));
    });

    // Start animations
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _animationController.forward();
      _pulseController.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isWeb = screenWidth > 600;
    final isMobile = screenWidth < 600;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isWeb ? 32.0 : 16.0,
        vertical: isWeb ? 80.0 : 60.0,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            theme.primaryColor.withOpacity(0.05),
            theme.scaffoldBackgroundColor,
            theme.primaryColor.withOpacity(0.03),
          ],
        ),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Column(
          children: [
            // Animated Header
            AnimatedBuilder(
              animation: _titleAnimation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, 30 * (1 - _titleAnimation.value)),
                  child: Opacity(
                    opacity: _titleAnimation.value,
                    child: Column(
                      children: [
                        // Contact Badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: theme.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(
                              color: theme.primaryColor.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.connect_without_contact,
                                size: 16,
                                color: theme.primaryColor,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Let\'s Connect',
                                style: TextStyle(
                                  fontSize: isWeb ? 16 : 14,
                                  fontWeight: FontWeight.w500,
                                  color: theme.primaryColor,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        const SectionTitle(title: 'Contact Me'),
                        const SizedBox(height: 16),
                        
                        Container(
                          constraints: const BoxConstraints(maxWidth: 600),
                          child: Text(
                            'Ready to bring your ideas to life? Let\'s discuss your next project and create something amazing together!',
                            style: TextStyle(
                              fontSize: isWeb ? 18 : 16,
                              color: theme.textTheme.bodyLarge?.color?.withOpacity(0.7),
                              fontFamily: 'Poppins',
                              height: 1.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 48),

            // Contact Information and Social Links
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 800) {
                  // Desktop layout
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 1,
                        child: _buildContactInfo(),
                      ),
                      const SizedBox(width: 40),
                      Expanded(
                        flex: 1,
                        child: _buildSocialLinks(),
                      ),
                    ],
                  );
                } else {
                  // Mobile/Tablet layout
                  return Column(
                    children: [
                      _buildContactInfo(),
                      const SizedBox(height: 40),
                      _buildSocialLinks(),
                    ],
                  );
                }
              },
            ),

            const SizedBox(height: 48),

            // Download CV Button
            _buildDownloadCVButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildContactInfo() {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isWeb = screenWidth > 600;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Container(
          margin: const EdgeInsets.only(bottom: 24),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: theme.primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.info_outline,
                  color: theme.primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Contact Information',
                style: TextStyle(
                  fontSize: isWeb ? 24 : 20,
                  fontWeight: FontWeight.w700,
                  color: theme.textTheme.titleLarge?.color,
                  fontFamily: 'Poppins',
                ),
              ),
            ],
          ),
        ),

        // Contact Details
        ...List.generate(_contactDetails.length, (index) {
          return AnimatedBuilder(
            animation: _contactAnimations[index],
            builder: (context, child) {
              return Transform.scale(
                scale: _contactAnimations[index].value,
                child: Transform.translate(
                  offset: Offset(0, 30 * (1 - _contactAnimations[index].value)),
                  child: Opacity(
                    opacity: _contactAnimations[index].value,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: _buildContactCard(_contactDetails[index]),
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ],
    );
  }

  Widget _buildContactCard(ContactInfo contact) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.primaryColor.withOpacity(0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            HapticFeedback.lightImpact();
            contact.action();
          },
          onLongPress: () {
            HapticFeedback.mediumImpact();
            _copyToClipboard(contact.value, contact.title);
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.primaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    contact.icon,
                    color: theme.primaryColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        contact.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: theme.textTheme.titleMedium?.color,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        contact.subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: theme.primaryColor.withOpacity(0.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSocialLinks() {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isWeb = screenWidth > 600;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Container(
          margin: const EdgeInsets.only(bottom: 24),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: theme.primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.share,
                  color: theme.primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Social Links',
                style: TextStyle(
                  fontSize: isWeb ? 24 : 20,
                  fontWeight: FontWeight.w700,
                  color: theme.textTheme.titleLarge?.color,
                  fontFamily: 'Poppins',
                ),
              ),
            ],
          ),
        ),

        // Social Links Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isWeb ? 2 : 1,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: isWeb ? 2.5 : 4,
          ),
          itemCount: _socialLinks.length,
          itemBuilder: (context, index) {
            return AnimatedBuilder(
              animation: _socialAnimations[index],
              builder: (context, child) {
                return Transform.scale(
                  scale: _socialAnimations[index].value,
                  child: Transform.translate(
                    offset: Offset(0, 30 * (1 - _socialAnimations[index].value)),
                    child: Opacity(
                      opacity: _socialAnimations[index].value,
                      child: _buildSocialCard(_socialLinks[index]),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildSocialCard(SocialLink social) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: social.color.withOpacity(0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: social.color.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            HapticFeedback.lightImpact();
            launchUrl(Uri.parse(social.url));
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: social.color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    social.icon,
                    color: social.color,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        social.title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: theme.textTheme.titleMedium?.color,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        social.subtitle,
                        style: TextStyle(
                          fontSize: 11,
                          color: theme.textTheme.bodySmall?.color?.withOpacity(0.7),
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.launch,
                  size: 16,
                  color: social.color.withOpacity(0.7),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDownloadCVButton() {
    final theme = Theme.of(context);

    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return Transform.scale(
          scale: 1.0 + (_pulseController.value * 0.05),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              gradient: LinearGradient(
                colors: [
                  theme.primaryColor,
                  theme.primaryColor.withOpacity(0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: theme.primaryColor.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(50),
                onTap: () {
                  HapticFeedback.mediumImpact();
                  launchUrl(Uri.parse('assets/cv.pdf'));
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.download,
                        color: Colors.white,
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Download CV',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _copyToClipboard(String value, String type) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$type copied to clipboard!'),
        backgroundColor: Theme.of(context).primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}

class ContactInfo {
  final IconData icon;
  final String title;
  final String subtitle;
  final String value;
  final VoidCallback action;

  ContactInfo({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.action,
  });
}

class SocialLink {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final String url;

  SocialLink({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.url,
  });
}