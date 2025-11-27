import 'package:flutter/material.dart';

class MenuItem {
  final String title;
  final String subtitle;
  final String link;
  final IconData icon;

  MenuItem({
    required this.title,
    required this.subtitle,
    required this.link,
    required this.icon,
  });
}

final appMenuItems = <MenuItem>[
    MenuItem(
      title: 'Buttons',
      subtitle: 'Various button styles',
      link: '/buttons',
      icon: Icons.smart_button_outlined,
    ),
    MenuItem(
      title: 'Cards',
      subtitle: 'Different card designs',
      link: '/cards',
      icon: Icons.credit_card,
    ),
    MenuItem(
      title: 'Animated',
      subtitle: 'Animations and transitions',
      link: '/animated',
      icon: Icons.play_circle_outline,
    ),
    MenuItem(
      title: 'App Tutorial',
      subtitle: 'Introduction to the app',
      link: '/app_tutorial',
      icon: Icons.school_outlined,
    ),
    MenuItem(
      title: 'Infinite Scroll',
      subtitle: 'Endless scrolling lists',
      link: '/infinite_scroll',
      icon: Icons.list_alt,
    ),
    MenuItem(
      title: 'UI Controls',
      subtitle: 'Various UI controls',
      link: '/iu_controls',
      icon: Icons.check_box_outlined,
    ),
    MenuItem(
      title: 'Progress Indicators',
      subtitle: 'Loading and progress indicators',
      link: '/progress',
      icon: Icons.refresh_outlined,
    ),
    MenuItem(
      title: 'Snackbars',
      subtitle: 'In-app notifications',
      link: '/snackbar',
      icon: Icons.info_outline,
    ),
  ];

