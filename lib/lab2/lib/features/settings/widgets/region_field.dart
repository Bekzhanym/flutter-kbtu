import 'package:flutter/material.dart';
import 'package:trip_planner/features/countries/models/country_region.dart';

class RegionField extends StatelessWidget {
  const RegionField({super.key, required this.value, required this.onChanged});

  final CountryRegion? value;
  final ValueChanged<CountryRegion?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<CountryRegion?>(
      initialValue: value,
      onChanged: onChanged,
      decoration: const InputDecoration(
        labelText: 'Catalogue opens with',
        prefixIcon: Icon(Icons.public),
        border: OutlineInputBorder(),
      ),
      items: [
        const DropdownMenuItem(value: null, child: Text('All regions')),
        for (final r in CountryRegion.values)
          DropdownMenuItem(value: r, child: Text(r.apiName)),
      ],
    );
  }
}
