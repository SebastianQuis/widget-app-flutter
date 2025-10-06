import 'package:flutter/material.dart';

const appMenuItems = <MenuItem>[
  MenuItem(
    title: 'Botones',
    icon: Icons.smart_button_outlined,
    subtitle: 'Muchos botones',
    link: '/buttons',
  ),
  MenuItem(
    title: 'Cards',
    icon: Icons.card_giftcard,
    subtitle: 'Muchos cards',
    link: '/cards',
  ),
];

class MenuItem {
  final String title;
  final String subtitle;
  final String link;
  final IconData icon;

  const MenuItem({
    required this.title,
    required this.icon,
    required this.subtitle,
    required this.link,
  });
}
