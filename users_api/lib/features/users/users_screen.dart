import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/api/api_exception.dart';
import 'user.dart';
import 'users_model.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<UsersModel>();

    if (model.loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final error = model.error;

    if (error != null) {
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

    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: RefreshIndicator(
        onRefresh: model.load,
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: model.items.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final user = model.items[index];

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
    );
  }
}

class UserDetailScreen extends StatelessWidget {
  const UserDetailScreen({super.key, required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Username: ${user.username}'),
          const SizedBox(height: 8),
          Text('Email: ${user.email}'),
          const SizedBox(height: 8),
          Text('Phone: ${user.phone}'),
          const SizedBox(height: 8),
          Text('Website: ${user.website ?? '—'}'),
          const SizedBox(height: 8),
          Text('City: ${user.address.city}'),
          const SizedBox(height: 8),
          Text('Street: ${user.address.street}'),
          const SizedBox(height: 8),
          Text('Company: ${user.company.name}'),
          const SizedBox(height: 8),
          Text('Catch phrase: ${user.company.catchPhrase}'),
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
