import 'package:flutter/material.dart';
import 'custom_card.dart';
import 'section_title.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SectionTitle(title: 'Experience'),
          CustomCard(
            child: ListTile(
              title: const Text('Freelancer', style: TextStyle(fontFamily: 'Poppins')),
              subtitle: const Text('Jan 2022 - Present\nDeveloped 10+ Flutter apps for clients.'),
              trailing: const Text('Pakistan'),
            ),
          ),
          CustomCard(
            child: ListTile(
              title: const Text('BS Computer Science', style: TextStyle(fontFamily: 'Poppins')),
              subtitle: const Text('2018 - 2022\nUniversity of Lahore'),
              trailing: const Text('Lahore, PK'),
            ),
          ),
        ],
      ),
    );
  }
}