import 'package:flutter/material.dart';

class AboutTile extends StatelessWidget {
  const AboutTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: Icon(icon),
    title: Text(value),
    subtitle: Text(label),
  );
}
