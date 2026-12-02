import 'package:flutter/material.dart';

class CityFilterBar extends StatelessWidget {
  const CityFilterBar({
    super.key,
    required this.cities,
    required this.selected,
    required this.onSelected,
  });

  final List<String> cities;
  final String? selected;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        children: [
          for (final c in [null, ...cities])
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: ChoiceChip(
                label: Text(c ?? 'All'),
                selected: c == selected,
                onSelected: (_) => onSelected(c),
              ),
            ),
        ],
      ),
    );
  }
}
