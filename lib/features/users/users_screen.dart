import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../settings/settings_model.dart';
import '../settings/settings_screen.dart';
import '../profile/profile_screen.dart';
import 'user.dart';
import 'user_detail_screen.dart';
import 'users_model.dart';
import 'widgets/empty_state.dart';
import 'widgets/error_view.dart';
import 'widgets/filter_row.dart';
import 'widgets/offline_banner.dart';
import 'widgets/user_tile.dart';
import 'widgets/users_header.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<UsersModel>();
    final settings = context.watch<SettingsModel>();

    if (model.loading && model.items.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (model.error != null && model.items.isEmpty) {
      return ErrorView(error: model.error!, onRetry: model.load);
    }

    final List<User> users = settings.city == null
        ? model.items
        : model.items
              .where((user) => user.address.city == settings.city)
              .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            tooltip: 'Profile',
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const ProfileScreen()));
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Settings',
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const SettingsScreen()));
            },
          ),
        ],
      ),
      body: Column(
        children: [
          if (model.fromCache) OfflineBanner(onRetry: model.load),

          UsersHeader(count: users.length),

          FilterRow(city: settings.city),

          Expanded(
            child: users.isEmpty
                ? const EmptyState()
                : _UsersList(users: users, onRefresh: model.load),
          ),
        ],
      ),
    );
  }
}

class _UsersList extends StatelessWidget {
  const _UsersList({required this.users, required this.onRefresh});

  final List<User> users;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: users.length,
        separatorBuilder: (_, _) {
          return const Divider(height: 1);
        },
        itemBuilder: (context, index) {
          final user = users[index];

          return UserTile(
            user: user,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => UserDetailScreen(user: user)),
              );
            },
          );
        },
      ),
    );
  }
}
