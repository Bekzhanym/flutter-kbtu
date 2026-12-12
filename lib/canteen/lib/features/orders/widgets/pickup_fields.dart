import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';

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
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedButton<bool>(
          segments: [
            ButtonSegment(value: false, label: Text(l10n.today)),
            ButtonSegment(value: true, label: Text(l10n.tomorrow)),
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
          decoration: InputDecoration(
            labelText: l10n.pickupTime,
            hintText: l10n.tapToChoose,
            prefixIcon: const Icon(Icons.schedule),
            border: const OutlineInputBorder(),
          ),
        ),
      ],
    );
  }
}
