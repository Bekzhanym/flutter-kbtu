import 'package:flutter/material.dart';

class PickupFields extends StatelessWidget {
  const PickupFields({
    super.key,
    required this.tomorrow,
    required this.onDayChanged,
    required this.timeText,
    required this.onPickTime,
    required this.validator,
  });

  final bool tomorrow;
  final ValueChanged<bool> onDayChanged;
  final TextEditingController timeText;
  final VoidCallback onPickTime;
  final FormFieldValidator<String> validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedButton<bool>(
          segments: const [
            ButtonSegment(value: false, label: Text('Today')),
            ButtonSegment(value: true, label: Text('Tomorrow')),
          ],
          selected: {tomorrow},
          onSelectionChanged: (s) => onDayChanged(s.first),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: timeText,
          readOnly: true,
          onTap: onPickTime,
          validator: validator,
          decoration: const InputDecoration(
            labelText: 'Pickup time',
            hintText: 'Tap to choose',
            prefixIcon: Icon(Icons.schedule),
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }
}
