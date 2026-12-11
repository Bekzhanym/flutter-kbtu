import 'package:flutter/material.dart';

class MealImage extends StatelessWidget {
  const MealImage(this.url, {super.key, this.size});

  final String url;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fallback = ColoredBox(
      color: scheme.surfaceContainerHighest,
      child: Center(
        child: Icon(Icons.restaurant, color: scheme.onSurfaceVariant),
      ),
    );
    return SizedBox(
      width: size,
      height: size,
      child: Image.network(
        url,
        fit: BoxFit.cover,
        semanticLabel: 'Dish photo',
        errorBuilder: (_, _, _) => fallback,
        loadingBuilder: (_, child, progress) =>
            progress == null ? child : fallback,
      ),
    );
  }
}
