import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:porttflolioo/Utils/constants.dart';
import 'package:porttflolioo/Utils/responsive.dart';
import 'package:porttflolioo/models/project_model.dart';
import 'package:url_launcher/url_launcher.dart';
import 'custom_button.dart';
import 'custom_card.dart';
import 'section_title.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection>
    with TickerProviderStateMixin {
  String _filter = 'All';
  late AnimationController _filterController;
  late AnimationController _projectsController;
  late List<AnimationController> _cardControllers;
  late List<Animation<double>> _cardAnimations;

  final List<String> _categories = ['All', 'Mobile Apps', 'Web Apps', 'UI/UX'];

  @override
  void initState() {
    super.initState();
    
    _filterController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _projectsController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Initialize card controllers and animations
    _cardControllers = [];
    _cardAnimations = [];
    
    _initializeAnimations();
    
    // Start initial animations
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _filterController.forward();
      Future.delayed(const Duration(milliseconds: 300), () {
        _projectsController.forward();
      });
    });
  }

  void _initializeAnimations() {
    // Dispose existing controllers properly
    for (var controller in _cardControllers) {
      if (controller.isAnimating) {
        controller.stop();
      }
      controller.dispose();
    }
    _cardControllers.clear();
    _cardAnimations.clear();

    final filteredProjects = _filter == 'All'
        ? kProjects
        : kProjects.where((p) => p.category == _filter).toList();

    // Create animations for each project card
    for (int i = 0; i < filteredProjects.length; i++) {
      final controller = AnimationController(
        duration: Duration(milliseconds: 800 + (i * 100)),
        vsync: this,
      );
      
      final animation = Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: Curves.elasticOut,
      ));

      _cardControllers.add(controller);
      _cardAnimations.add(animation);
    }
  }

  void _animateProjectCards() {
    for (int i = 0; i < _cardControllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 100), () {
        if (mounted) {
          _cardControllers[i].forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _filterController.dispose();
    _projectsController.dispose();
    for (var controller in _cardControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isWeb = screenWidth > 600;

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
            theme.scaffoldBackgroundColor,
          ],
        ),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1400),
        child: Column(
          children: [
            // Animated Header Section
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
                        // Projects Badge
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
                                Icons.laptop_mac,
                                size: 16,
                                color: theme.primaryColor,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Portfolio Showcase',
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
                        const SectionTitle(title: 'Projects'),
                        const SizedBox(height: 16),
                        
                        Container(
                          constraints: const BoxConstraints(maxWidth: 600),
                          child: Text(
                            'Explore my latest work and creative solutions across different platforms',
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

            const SizedBox(height: 40),

            // Enhanced Filter Chips
            AnimatedBuilder(
              animation: _filterController,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, 20 * (1 - _filterController.value)),
                  child: Opacity(
                    opacity: _filterController.value,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: _categories.map((filter) {
                            final isSelected = _filter == filter;
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(25),
                                    onTap: () => _onFilterChanged(filter),
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 300),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 12,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? theme.primaryColor
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(25),
                                        border: Border.all(
                                          color: isSelected
                                              ? theme.primaryColor
                                              : theme.primaryColor.withOpacity(0.3),
                                          width: 2,
                                        ),
                                        boxShadow: isSelected
                                            ? [
                                                BoxShadow(
                                                  color: theme.primaryColor.withOpacity(0.3),
                                                  blurRadius: 8,
                                                  offset: const Offset(0, 4),
                                                ),
                                              ]
                                            : null,
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (isSelected)
                                            Container(
                                              margin: const EdgeInsets.only(right: 8),
                                              child: Icon(
                                                _getFilterIcon(filter),
                                                size: 16,
                                                color: Colors.white,
                                              ),
                                            ),
                                          Text(
                                            filter,
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: isWeb ? 14 : 13,
                                              fontWeight: FontWeight.w600,
                                              color: isSelected
                                                  ? Colors.white
                                                  : theme.primaryColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 40),

            // Projects Grid
            _buildAnimatedProjectsGrid(context),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedProjectsGrid(BuildContext context) {
    final filteredProjects = _filter == 'All'
        ? kProjects
        : kProjects.where((p) => p.category == _filter).toList();

    return Responsive(
      mobile: _buildProjectGrid(filteredProjects, 1),
      tablet: _buildProjectGrid(filteredProjects, 2),
      desktop: _buildProjectGrid(filteredProjects, 3),
    );
  }

  Widget _buildProjectGrid(List<Project> projects, int crossAxisCount) {
    if (projects.isEmpty) {
      return _buildEmptyState();
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 0.75,
      ),
      itemCount: projects.length,
      itemBuilder: (context, index) {
        final project = projects[index];
        
        if (index < _cardAnimations.length) {
          return AnimatedBuilder(
            animation: _cardAnimations[index],
            builder: (context, child) {
              // Clamp the animation value to ensure it's between 0.0 and 1.0
              final animationValue = _cardAnimations[index].value.clamp(0.0, 1.0);
              
              return Transform.scale(
                scale: animationValue,
                child: Transform.translate(
                  offset: Offset(0, 50 * (1 - animationValue)),
                  child: Opacity(
                    opacity: animationValue,
                    child: _buildProjectCard(project, index),
                  ),
                ),
              );
            },
          );
        }
        
        return _buildProjectCard(project, index);
      },
    );
  }

  Widget _buildProjectCard(Project project, int index) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isWeb = screenWidth > 600;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => _showProjectDetails(project),
          child: Container(
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: theme.primaryColor.withOpacity(0.1),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Project Image with Overlay
                Expanded(
                  flex: 5,
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                        child: Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                theme.primaryColor.withOpacity(0.1),
                                theme.primaryColor.withOpacity(0.05),
                              ],
                            ),
                          ),
                          child: Image.asset(
                            // Use the image from project data instead of hardcoded path
                            (kDebugMode && kIsWeb) 
                                ? project.image.replaceFirst('assets/', '')
                                : project.image,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: theme.primaryColor.withOpacity(0.1),
                                child: Icon(
                                  Icons.image,
                                  size: 50,
                                  color: theme.primaryColor.withOpacity(0.5),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      
                      // Category Badge
                      Positioned(
                        top: 12,
                        left: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: theme.primaryColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            project.category,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      
                      // Hover Overlay
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.1),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Project Info
                Expanded(
                  flex: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Text(
                          project.title,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: isWeb ? 18 : 16,
                            fontWeight: FontWeight.w700,
                            color: theme.textTheme.titleLarge?.color,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        
                        const SizedBox(height: 8),
                        
                        // Description
                        Expanded(
                          child: Text(
                            project.description,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: isWeb ? 14 : 13,
                              color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                              height: 1.4,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        
                        const SizedBox(height: 12),
                        
                        // Technologies
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: theme.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            project.technologies,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11,
                              color: theme.primaryColor,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        
                        const SizedBox(height: 12),
                        
                        // Action Buttons
                        Row(
                          children: [
                            Expanded(
                              child: _buildActionButton(
                                'GitHub',
                                Icons.code,
                                () => launchUrl(Uri.parse(project.github)),
                                theme,
                                isPrimary: false,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _buildActionButton(
                                'Demo',
                                Icons.launch,
                                () => launchUrl(Uri.parse(project.demo)),
                                theme,
                                isPrimary: true,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(
    String text,
    IconData icon,
    VoidCallback onPressed,
    ThemeData theme, {
    bool isPrimary = false,
  }) {
    return Container(
      height: 36,
      child: Material(
        color: isPrimary ? theme.primaryColor : Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onPressed,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: isPrimary
                  ? null
                  : Border.all(color: theme.primaryColor.withOpacity(0.5)),
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    size: 14,
                    color: isPrimary ? Colors.white : theme.primaryColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    text,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isPrimary ? Colors.white : theme.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    final theme = Theme.of(context);
    return Container(
      height: 300,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: theme.primaryColor.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'No projects found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: theme.textTheme.titleMedium?.color,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try selecting a different category',
            style: TextStyle(
              fontSize: 14,
              color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }

  void _onFilterChanged(String newFilter) {
    if (_filter != newFilter) {
      // First stop all existing animations
      for (var controller in _cardControllers) {
        controller.stop();
        controller.reset();
      }
      
      setState(() {
        _filter = newFilter;
      });
      
      // Reinitialize animations for new filtered projects
      _initializeAnimations();
      
      // Add a small delay before starting new animations
      Future.delayed(const Duration(milliseconds: 50), () {
        if (mounted) {
          _animateProjectCards();
        }
      });
    }
  }

  void _showProjectDetails(Project project) {
    // Implement project detail modal or navigation
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(project.title),
        content: Text(project.description),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  IconData _getFilterIcon(String filter) {
    switch (filter) {
      case 'Mobile Apps':
        return Icons.phone_android;
      case 'Web Apps':
        return Icons.web;
      case 'UI/UX':
        return Icons.design_services;
      default:
        return Icons.apps;
    }
  }
}