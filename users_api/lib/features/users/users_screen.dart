import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/api/api_exception.dart';
import '../../core/settings/settings_model.dart';
import '../../core/settings/settings_screen.dart';
import '../profile/profile_screen.dart';
import 'user.dart';
import 'users_model.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<UsersModel>();
    final settings = context.watch<SettingsModel>();

    if (model.loading && model.items.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final error = model.error;

    if (error != null && model.items.isEmpty) {
      return switch (error) {
        NoConnectionException() => _OfflineView(onRetry: model.load),
        NotFoundException() ||
        UnauthorizedException() => const _GenericErrorView(),
        ServerException(:final status) => _ServerErrorView(
          status: status,
          onRetry: model.load,
        ),
        BadResponseException() => const _GenericErrorView(),
      };
    }

    final filteredUsers = settings.city == null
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
          if (model.fromCache)
            MaterialBanner(
              content: const Text('Saved data · no connection'),
              actions: [
                TextButton(onPressed: model.load, child: const Text('Retry')),
              ],
            ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: model.load,
              child: ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: filteredUsers.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final user = filteredUsers[index];

                  return ListTile(
                    title: Text(user.name),
                    subtitle: Text('${user.email}\n${user.address.city}'),
                    isThreeLine: true,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => UserDetailScreen(user: user),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class UserDetailScreen extends StatelessWidget {
  const UserDetailScreen({super.key, required this.user});

  final User user;

  Future<void> _open(BuildContext context, Uri uri) async {
    final opened = await launchUrl(uri);

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('No app can open this')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final website = user.website;

    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Username'),
            subtitle: Text(user.username),
          ),
          ListTile(
            leading: const Icon(Icons.email),
            title: const Text('Email'),
            subtitle: Text(user.email),
            onTap: () async {
              await _open(context, Uri(scheme: 'mailto', path: user.email));
            },
          ),
          ListTile(
            leading: const Icon(Icons.phone),
            title: const Text('Phone'),
            subtitle: Text(user.phone),
            onTap: () async {
              await _open(context, Uri(scheme: 'tel', path: user.phoneDigits));
            },
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Website'),
            subtitle: Text(website ?? '—'),
            onTap: website == null
                ? null
                : () async {
                    await _open(context, Uri.parse('https://$website'));
                  },
          ),
          ListTile(
            title: const Text('City'),
            subtitle: Text(user.address.city),
          ),
          ListTile(
            title: const Text('Street'),
            subtitle: Text(user.address.street),
          ),
          ListTile(
            title: const Text('Company'),
            subtitle: Text(user.company.name),
          ),
          ListTile(
            title: const Text('Catch phrase'),
            subtitle: Text(user.company.catchPhrase),
          ),
        ],
      ),
    );
  }
}

class _OfflineView extends StatelessWidget {
  const _OfflineView({required this.onRetry});

  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FilledButton(
          onPressed: onRetry,
          child: const Text('Offline · Retry'),
        ),
      ),
    );
  }
}

class _ServerErrorView extends StatelessWidget {
  const _ServerErrorView({required this.status, required this.onRetry});

  final int status;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Server error: $status'),
            const SizedBox(height: 12),
            FilledButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}

class _GenericErrorView extends StatelessWidget {
  const _GenericErrorView();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Something went wrong')));
  }
}
