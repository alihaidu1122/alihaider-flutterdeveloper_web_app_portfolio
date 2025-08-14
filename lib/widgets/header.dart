import 'package:flutter/material.dart';
import 'package:porttflolioo/Utils/constants.dart';
import 'package:porttflolioo/Utils/responsive.dart';
import 'package:porttflolioo/Utils/theme.dart';

import 'package:provider/provider.dart';

class Header extends StatelessWidget {
  final Function(String) onNavTap;

  const Header({super.key, required this.onNavTap});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 2,
      title: Row(
        children: [
          Text(kName, style: kHeadingStyle.copyWith(fontSize: 24)),
          const Spacer(),
          if (MediaQuery.of(context).size.width < 600)
            IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => _showMobileMenu(context),
            )
          else
            _buildNavButtons(context),
          const SizedBox(width: 16),
          IconButton(
            icon: Icon(Provider.of<ThemeProvider>(context).isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => Provider.of<ThemeProvider>(context, listen: false).toggleTheme(),
          ),
        ],
      ),
    );
  }

  Widget _buildNavButtons(BuildContext context) {
    final navItems = ['Home', 'About', 'Skills', 'Projects', 'Experience', 'Contact'];
    return Row(
      children: navItems.map((item) => TextButton(
        onPressed: () => onNavTap(item),
        child: Text(item, style: const TextStyle(fontFamily: 'Poppins')),
      )).toList(),
    );
  }

  void _showMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: ['Home', 'About', 'Skills', 'Projects', 'Experience', 'Contact']
            .map((item) => ListTile(
                  title: Text(item, style: const TextStyle(fontFamily: 'Poppins')),
                  onTap: () {
                    onNavTap(item);
                    Navigator.pop(context);
                  },
                ))
            .toList(),
      ),
    );
  }
}