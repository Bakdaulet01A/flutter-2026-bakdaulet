import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'user.dart';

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
            onTap: () =>
                _open(context, Uri(scheme: 'mailto', path: user.email)),
          ),
          ListTile(
            leading: const Icon(Icons.phone),
            title: const Text('Phone'),
            subtitle: Text(user.phone),
            onTap: () =>
                _open(context, Uri(scheme: 'tel', path: user.phoneDigits)),
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Website'),
            subtitle: Text(website ?? '—'),
            onTap: website == null
                ? null
                : () => _open(context, Uri.parse('https://$website')),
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
