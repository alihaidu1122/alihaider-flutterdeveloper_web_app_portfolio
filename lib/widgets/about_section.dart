import 'package:flutter/material.dart';
import 'package:porttflolioo/Utils/constants.dart' show kHeadingStyle;
import 'custom_card.dart';
import 'section_title.dart';

class AboutSection extends StatefulWidget {
  const AboutSection({super.key});

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _counterController;
  late List<Animation<double>> _cardAnimations;
  late Animation<double> _textAnimation;
  late Animation<double> _titleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _counterController = AnimationController(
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

    _textAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 0.6, curve: Curves.easeOut),
    ));

    _cardAnimations = List.generate(3, (index) {
      return Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: _animationController,
        curve: Interval(
          0.4 + (index * 0.1),
          0.8 + (index * 0.1),
          curve: Curves.elasticOut,
        ),
      ));
    });

    // Start animations when widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _animationController.forward();
      Future.delayed(const Duration(milliseconds: 800), () {
        _counterController.forward();
      });
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _counterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWeb = screenWidth > 600;
    final theme = Theme.of(context);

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
            theme.scaffoldBackgroundColor,
            theme.primaryColor.withOpacity(0.02),
          ],
        ),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Animated Section Title
            AnimatedBuilder(
              animation: _titleAnimation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, 30 * (1 - _titleAnimation.value)),
                  child: Opacity(
                    opacity: _titleAnimation.value,
                    child: Column(
                      children: [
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
                          child: Text(
                            'Get To Know Me',
                            style: TextStyle(
                              fontSize: isWeb ? 16 : 14,
                              fontWeight: FontWeight.w500,
                              color: theme.primaryColor,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const SectionTitle(title: 'About Me'),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 32),

            // Enhanced About Text with Animation
            AnimatedBuilder(
              animation: _textAnimation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, 20 * (1 - _textAnimation.value)),
                  child: Opacity(
                    opacity: _textAnimation.value,
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 800),
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: theme.cardColor,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                        border: Border.all(
                          color: theme.primaryColor.withOpacity(0.1),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          // Quote icon
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: theme.primaryColor.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.format_quote,
                              color: theme.primaryColor,
                              size: 24,
                            ),
                          ),
                          const SizedBox(height: 20),
                          
                          // Enhanced about text
                          RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: isWeb ? 18 : 16,
                                height: 1.8,
                                color: theme.textTheme.bodyLarge?.color,
                              ),
                              children: [
                                const TextSpan(
                                  text: 'I am a ',
                                ),
                                TextSpan(
                                  text: 'passionate Flutter developer',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: theme.primaryColor,
                                  ),
                                ),
                                const TextSpan(
                                  text: ' with 1+ years of experience in building ',
                                ),
                                TextSpan(
                                  text: 'cross-platform mobile applications',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: theme.primaryColor,
                                  ),
                                ),
                                const TextSpan(
                                  text: '. Based in ',
                                ),
                                TextSpan(
                                  text: 'Pakistan',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: theme.primaryColor,
                                  ),
                                ),
                                const TextSpan(
                                  text: ', I specialize in creating user-friendly, high-performance apps for clients worldwide.',
                                ),
                              ],
                            ),
                          ),
                          
                          const SizedBox(height: 20),
                          
                          // Skills tags
                          Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              _buildSkillTag('Flutter', theme),
                              _buildSkillTag('Dart', theme),
                              _buildSkillTag('Mobile Dev', theme),
                              _buildSkillTag('UI/UX', theme),
                              _buildSkillTag('Cross Platform', theme),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 48),

            // Enhanced Stats Cards with Staggered Animation
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 900) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: _buildAnimatedStatCards(),
                  );
                } else if (constraints.maxWidth > 600) {
                  return Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 16,
                    runSpacing: 16,
                    children: _buildAnimatedStatCards(),
                  );
                } else {
                  return Column(
                    children: _buildAnimatedStatCards()
                        .asMap()
                        .entries
                        .map((entry) => Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: entry.value,
                            ))
                        .toList(),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillTag(String skill, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: theme.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: theme.primaryColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Text(
        skill,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: theme.primaryColor,
          fontFamily: 'Poppins',
        ),
      ),
    );
  }

  List<Widget> _buildAnimatedStatCards() {
    final stats = [
      {'number': '10+', 'label': 'Projects Completed', 'icon': Icons.work_outline},
      {'number': '1+', 'label': 'Years Experience', 'icon': Icons.timeline},
      {'number': '5+', 'label': 'Happy Clients', 'icon': Icons.people_outline},
    ];

    return stats.asMap().entries.map((entry) {
      final index = entry.key;
      final stat = entry.value;
      
      return AnimatedBuilder(
        animation: _cardAnimations[index],
        builder: (context, child) {
          return Transform.scale(
            scale: _cardAnimations[index].value,
            child: Transform.translate(
              offset: Offset(0, 30 * (1 - _cardAnimations[index].value)),
              child: Opacity(
                opacity: _cardAnimations[index].value,
                child: _buildEnhancedStatCard(
                  stat['number'] as String,
                  stat['label'] as String,
                  stat['icon'] as IconData,
                  index,
                ),
              ),
            ),
          );
        },
      );
    }).toList();
  }

  Widget _buildEnhancedStatCard(String number, String label, IconData icon, int index) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isWeb = screenWidth > 600;

    return Container(
      constraints: BoxConstraints(
        minWidth: isWeb ? 200 : 150,
        maxWidth: isWeb ? 250 : 200,
        minHeight: isWeb ? 160 : 140,
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              theme.cardColor,
              theme.primaryColor.withOpacity(0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: theme.primaryColor.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
          border: Border.all(
            color: theme.primaryColor.withOpacity(0.2),
            width: 1.5,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () {},
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Icon with background
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: theme.primaryColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icon,
                      color: theme.primaryColor,
                      size: isWeb ? 28 : 24,
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Animated Counter
                  AnimatedBuilder(
                    animation: _counterController,
                    builder: (context, child) {
                      final value = _counterController.value;
                      final targetNumber = int.tryParse(number.replaceAll('+', '')) ?? 0;
                      final currentNumber = (targetNumber * value).round();
                      
                      return ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: [
                            theme.primaryColor,
                            theme.primaryColor.withOpacity(0.8),
                          ],
                        ).createShader(bounds),
                        child: Text(
                          '$currentNumber${number.contains('+') ? '+' : ''}',
                          style: kHeadingStyle.copyWith(
                            fontSize: isWeb ? 36 : 32,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      );
                    },
                  ),
                  
                  const SizedBox(height: 8),
                  
                  Text(
                    label,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: isWeb ? 16 : 14,
                      fontWeight: FontWeight.w600,
                      color: theme.textTheme.bodyMedium?.color?.withOpacity(0.8),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}