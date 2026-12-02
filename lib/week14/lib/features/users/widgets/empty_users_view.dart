import 'package:flutter/material.dart';

class EmptyUsersView extends StatelessWidget {
  const EmptyUsersView({super.key, this.city, required this.onShowAll});

  final String? city;
  final VoidCallback onShowAll;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.person_search, size: 56),
          const SizedBox(height: 16),
          Text(city == null ? 'No users yet' : 'No users in $city'),
          if (city != null)
            TextButton(onPressed: onShowAll, child: const Text('Show all')),
        ],
      ),
    );
  }
}
