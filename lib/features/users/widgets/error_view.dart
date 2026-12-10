import 'package:flutter/material.dart';

import '../../../core/api/api_exception.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.error, required this.onRetry});

  final ApiException error;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    if (error is NoConnectionException) {
      return Scaffold(
        body: Center(
          child: FilledButton(
            onPressed: onRetry,
            child: const Text('No connection · Retry'),
          ),
        ),
      );
    }

    if (error is ServerException) {
      final serverError = error as ServerException;

      return Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Server error: ${serverError.status}'),
              const SizedBox(height: 12),
              FilledButton(onPressed: onRetry, child: const Text('Retry')),
            ],
          ),
        ),
      );
    }

    return const Scaffold(body: Center(child: Text('Something went wrong')));
  }
}
