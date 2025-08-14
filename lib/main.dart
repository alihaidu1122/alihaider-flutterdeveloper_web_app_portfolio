import 'package:flutter/material.dart';
import 'package:porttflolioo/Utils/theme.dart';
import 'package:porttflolioo/widgets/expereience_section.dart';
import 'package:porttflolioo/widgets/header.dart';
import 'package:porttflolioo/widgets/herp_section.dart';
import 'package:provider/provider.dart';

import 'widgets/about_section.dart';
import 'widgets/skills_section.dart';
import 'widgets/projects_section.dart';
import 'widgets/contact_section.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Portfolio',
            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode: themeProvider.isDarkMode
                ? ThemeMode.dark
                : ThemeMode.light,
            home: const PortfolioHome(),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  final _scrollController = ScrollController();
  final _homeKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _contactKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    // Add a small delay to ensure the widget is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = key.currentContext;
      if (context != null && mounted) {
        try {
          Scrollable.ensureVisible(
            context,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        } catch (e) {
          // Fallback: scroll using controller
          final RenderBox? renderBox = context.findRenderObject() as RenderBox?;
          if (renderBox != null) {
            final position = renderBox.localToGlobal(Offset.zero);
            _scrollController.animateTo(
              position.dy,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            );
          }
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64),
        child: Header(
          onNavTap: (section) {
            switch (section) {
              case 'Home':
                _scrollToSection(_homeKey);
                break;
              case 'About':
                _scrollToSection(_aboutKey);
                break;
              case 'Skills':
                _scrollToSection(_skillsKey);
                break;
              case 'Projects':
                _scrollToSection(_projectsKey);
                break;
              case 'Experience':
                _scrollToSection(_experienceKey);
                break;
              case 'Contact':
                _scrollToSection(_contactKey);
                break;
            }
          },
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        physics: const ClampingScrollPhysics(), // Better for web
        child: Column(
          children: [
            Container(
              key: _homeKey,
              child: const HeroSection(),
            ),
            Container(
              key: _aboutKey,
              child: const AboutSection(),
            ),
            Container(
              key: _skillsKey,
              child: const SkillsSection(),
            ),
            Container(
              key: _projectsKey,
              child: const ProjectsSection(),
            ),
            Container(
              key: _experienceKey,
              child: const ExperienceSection(),
            ),
            Container(
              key: _contactKey,
              child: const ContactSection(),
            ),
          ],
        ),
      ),
    );
  }
}