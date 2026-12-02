import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:week14/core/widgets/loading_view.dart';
import 'package:week14/features/settings/providers/settings_provider.dart';
import 'package:week14/features/users/providers/users_provider.dart';
import 'package:week14/features/users/widgets/city_filter_bar.dart';
import 'package:week14/features/users/widgets/empty_users_view.dart';
import 'package:week14/features/users/widgets/stale_banner.dart';
import 'package:week14/features/users/widgets/user_list.dart';
import 'package:week14/features/users/widgets/users_error_view.dart';

class UsersBody extends StatelessWidget {
  const UsersBody({super.key});

  @override
  Widget build(BuildContext context) {
    final m = context.watch<UsersProvider>();
    final settings = context.watch<SettingsProvider>();
    final city = settings.city;
    if (m.loading && m.items.isEmpty) return const LoadingView();
    if (m.error case final error?) {
      return UsersErrorView(error, onRetry: m.load);
    }

    final users = m.inCity(city);
    return Column(
      children: [
        if (m.fromCache) StaleBanner(onRetry: m.load),
        if (m.cities.length > 1)
          CityFilterBar(
            cities: m.cities,
            selected: city,
            onSelected: settings.setCity,
          ),
        Expanded(
          child: users.isEmpty
              ? EmptyUsersView(
                  city: city,
                  onShowAll: () => settings.setCity(null),
                )
              : UserList(users, onRefresh: m.load),
        ),
      ],
    );
  }
}
