import 'package:flutter/material.dart';
import 'package:porttflolioo/models/project_model.dart';

// Colors
const Color kPrimaryColor = Color(0xFF0D47A1); // Deep blue
const Color kBackgroundColor = Color(0xFFF5F5F5);
const Color kTextColor = Color(0xFF212121);
const Color kAccentColor = Color(0xFF757575);

// Dark theme colors
const Color kDarkPrimaryColor = Color(0xFF1976D2);
const Color kDarkBackgroundColor = Color(0xFF121212);
const Color kDarkTextColor = Color(0xFFE0E0E0);

// Typography
const TextStyle kHeadingStyle = TextStyle(fontSize: 32, fontWeight: FontWeight.bold, fontFamily: 'Poppins');
const TextStyle kSubtitleStyle = TextStyle(fontSize: 18, color: kAccentColor, fontFamily: 'Poppins');

// Content
const String kName = 'Ali Haider';
const String kTitle = 'Flutter Developer';
const String kSubtitle = 'Mobile App Developer | Freelancer | Based in Pakistan';
const String kEmail = 'alihaiderdeveloper01@gmail.com';
const String kPhone = '+92 3374898731';
const String kLocation = 'Lahore, Pakistan (PKT - UTC+5)';
const String kLinkedIn = 'https://www.linkedin.com/in/alihaider-flutterdeveloper/';
const String kGitHub = 'https://github.com/alihaidu1122';
const String kFiverr = 'https://fiverr.com/yourusername';
const String kWhatsApp = 'https://wa.me/923374898731?text=Hello%20from%20portfolio';

// Skills
const Map<String, double> kSkills = {
  'Flutter': 0.9,
  'Dart': 0.85,
  'Firebase': 0.8,
  'REST APIs': 0.75,
  'Git': 0.9,
};

// Projects
List<Project> kProjects = [
  Project(
    title: 'Inventory Management System',
    description: 'A Flutter-based Management platform with node js backend.',
    technologies: 'Flutter, Node js, Dart',
    image: 'assets/images/alwatoon.png',
    github: 'https://github.com/project1',
    demo: 'https://www.canva.com/design/DAGwC9FSC7Y/-jsuhIWBowrzgLxwM8AwVw/view?mode=prototype',
    category: 'Mobile Apps',
  ),
  Project(
    title: 'Ecoguarian Unit Task management',
    description: 'A productivity app with real-time syncing.',
    technologies: 'Flutter, REST APIs',
    image: 'assets/images/ecoguard.png',
    github: 'https://github.com/project2',
    demo: 'https://www.canva.com/design/DAGwDMYfELs/MaYAmAtgdOpuchVAtDgCFA/view?mode=prototype',
    category: 'Mobile Apps',
  ),
  Project(
    title: 'Weather App & Special Day Tracker',
    description: 'A productivity app with real-time syncing.',
    technologies: 'Flutter, Firebase',
    image: 'assets/images/servicefirst.png',
    github: 'https://www.canva.com/design/DAGwDINaTic/hnK7nYokpWYRk425PyZdxg/view?mode=prototype',
    demo: 'https://demo2.com',
    category: 'Mobile Apps',
  ),
  Project(
    title: 'Flirt Mate (Flirting skills App)',
    description: 'A productivity app with real-time syncing.',
    technologies: 'Flutter, REST APIs',
    image: 'assets/images/flirtmate.png',
    github: 'https://github.com/project2',
    demo: 'https://www.canva.com/design/DAGwDAkoY_w/m_3yYL2GA-5_iPXTC3MBOQ/view?mode=prototype',
    category: 'Mobile Apps',
  ),
  Project(
    title: 'Task Manager',
    description: 'A productivity app with real-time syncing.',
    technologies: 'Flutter, REST APIs',
    image: 'assets/images/project2.jpg',
    github: 'https://github.com/project2',
    demo: 'https://demo2.com',
    category: 'Mobile Apps',
  ),
  // Add 4 more projects
];