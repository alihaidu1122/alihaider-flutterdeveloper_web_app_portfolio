import 'package:flutter/material.dart';
import 'package:porttflolioo/Utils/constants.dart';
import 'section_title.dart';

class SkillsSection extends StatefulWidget {
  const SkillsSection({super.key});

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _progressController;
  late List<Animation<double>> _skillAnimations;
  late Map<String, Animation<double>> _progressAnimations;

  // Updated skills based on your profile
  final Map<String, double> skills = {
    'Flutter': 0.95,
    'Dart': 0.90,
    'Provider': 0.85,
    'GetX': 0.80,
    'Firebase': 0.85,
    'REST APIs': 0.90,
    'Animation': 0.80,
    'Payment Integration': 0.75,
    'State Management': 0.85,
    'UI/UX Design': 0.80,
    'Git & GitHub': 0.85,
    'SQLite': 0.75,
  };

  @override
  void initState() {
    super.initState();
    
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    
    _progressController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    // Create staggered animations for each skill
    final skillCount = skills.length;
    _skillAnimations = List.generate(skillCount, (index) {
      return Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: _animationController,
        curve: Interval(
          index * 0.08,
          0.4 + (index * 0.08),
          curve: Curves.elasticOut,
        ),
      ));
    });

    // Create progress animations for each skill
    _progressAnimations = {};
    skills.forEach((skillName, skillValue) {
      _progressAnimations[skillName] = Tween<double>(
        begin: 0.0,
        end: skillValue,
      ).animate(CurvedAnimation(
        parent: _progressController,
        curve: Curves.easeInOutCubic,
      ));
    });

    // Start animations
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _animationController.forward();
      Future.delayed(const Duration(milliseconds: 600), () {
        _progressController.forward();
      });
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _progressController.dispose();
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
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            theme.primaryColor.withOpacity(0.02),
            theme.scaffoldBackgroundColor,
            theme.primaryColor.withOpacity(0.02),
          ],
        ),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Column(
          children: [
            // Animated Section Header
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 1000),
              builder: (context, value, child) {
                return Transform.translate(
                  offset: Offset(0, 30 * (1 - value)),
                  child: Opacity(
                    opacity: value,
                    child: Column(
                      children: [
                        // Skills Badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: theme.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: theme.primaryColor.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.code,
                                size: 14,
                                color: theme.primaryColor,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'My Expertise',
                                style: TextStyle(
                                  fontSize: isWeb ? 14 : 12,
                                  fontWeight: FontWeight.w500,
                                  color: theme.primaryColor,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        const SectionTitle(title: 'Skills'),
                        const SizedBox(height: 12),
                        
                        // Description
                        Container(
                          constraints: const BoxConstraints(maxWidth: 600),
                          child: Text(
                            'Technologies and tools I use to build amazing mobile applications',
                            style: TextStyle(
                              fontSize: isWeb ? 16 : 14,
                              color: theme.textTheme.bodyLarge?.color?.withOpacity(0.7),
                              fontFamily: 'Poppins',
                              height: 1.4,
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

            const SizedBox(height: 32),

            // Compact Skills Grid
            LayoutBuilder(
              builder: (context, constraints) {
                int crossAxisCount = 3; // Default to 3 columns
                double childAspectRatio = 2.2;
                
                if (constraints.maxWidth > 1000) {
                  crossAxisCount = 3;
                  childAspectRatio = 2.5;
                } else if (constraints.maxWidth > 700) {
                  crossAxisCount = 3;
                  childAspectRatio = 2.2;
                } else if (constraints.maxWidth > 500) {
                  crossAxisCount = 2;
                  childAspectRatio = 2.0;
                } else {
                  crossAxisCount = 1;
                  childAspectRatio = 3.0;
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: childAspectRatio,
                  ),
                  itemCount: skills.length,
                  itemBuilder: (context, index) {
                    final skillEntry = skills.entries.elementAt(index);
                    return _buildCompactSkillCard(
                      skillEntry.key,
                      skillEntry.value,
                      index,
                      theme,
                      isWeb,
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 40),

            // Skills Summary
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 1500),
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: theme.primaryColor.withOpacity(0.2),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 15,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildSummaryItem(
                          Icons.phone_android,
                          'Flutter',
                          '2+ Years',
                          theme,
                          isWeb,
                        ),
                        if (!isMobile) _buildDivider(theme),
                        _buildSummaryItem(
                          Icons.code,
                          'Languages',
                          '3+',
                          theme,
                          isWeb,
                        ),
                        if (!isMobile) _buildDivider(theme),
                        _buildSummaryItem(
                          Icons.build,
                          'Projects',
                          '15+',
                          theme,
                          isWeb,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompactSkillCard(
    String skillName,
    double skillValue,
    int index,
    ThemeData theme,
    bool isWeb,
  ) {
    return AnimatedBuilder(
      animation: _skillAnimations[index],
      builder: (context, child) {
        return Transform.scale(
          scale: _skillAnimations[index].value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - _skillAnimations[index].value)),
            child: Opacity(
              opacity: _skillAnimations[index].value,
              child: Container(
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: theme.primaryColor.withOpacity(0.1),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {},
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Text(
                                  skillName,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: isWeb ? 15 : 13,
                                    fontWeight: FontWeight.w600,
                                    color: theme.textTheme.titleLarge?.color,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                              AnimatedBuilder(
                                animation: _progressAnimations[skillName]!,
                                builder: (context, child) {
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: theme.primaryColor.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      '${(_progressAnimations[skillName]!.value * 100).round()}%',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                        color: theme.primaryColor,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: 12),
                          
                          // Compact Progress Bar
                          Stack(
                            children: [
                              Container(
                                height: 4,
                                decoration: BoxDecoration(
                                  color: theme.primaryColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              AnimatedBuilder(
                                animation: _progressAnimations[skillName]!,
                                builder: (context, child) {
                                  return FractionallySizedBox(
                                    widthFactor: _progressAnimations[skillName]!.value,
                                    child: Container(
                                      height: 4,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            theme.primaryColor,
                                            theme.primaryColor.withOpacity(0.8),
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(2),
                                        boxShadow: [
                                          BoxShadow(
                                            color: theme.primaryColor.withOpacity(0.3),
                                            blurRadius: 2,
                                            offset: const Offset(0, 1),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSummaryItem(
    IconData icon,
    String label,
    String value,
    ThemeData theme,
    bool isWeb,
  ) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: theme.primaryColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: theme.primaryColor,
            size: isWeb ? 20 : 18,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: TextStyle(
            fontSize: isWeb ? 18 : 16,
            fontWeight: FontWeight.bold,
            color: theme.primaryColor,
            fontFamily: 'Poppins',
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: isWeb ? 12 : 11,
            color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
            fontFamily: 'Poppins',
          ),
        ),
      ],
    );
  }

  Widget _buildDivider(ThemeData theme) {
    return Container(
      width: 1,
      height: 40,
      color: theme.dividerColor.withOpacity(0.3),
    );
  }
}