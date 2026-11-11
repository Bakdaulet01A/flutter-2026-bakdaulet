import 'dart:async';

import 'package:flutter/material.dart';

import 'api/countdown.dart';

class CountdownScreen extends StatefulWidget {
  const CountdownScreen({super.key});

  @override
  State<CountdownScreen> createState() => _CountdownScreenState();
}

class _CountdownScreenState extends State<CountdownScreen> {
  late final Stream<int> _stream;

  late StreamSubscription<int> _subscription;

  int _left = 10;
  int _selected = 0;

  @override
  void initState() {
    super.initState();

    _stream = countdown(10);

    _subscription = countdown(10).listen((value) {
      if (!mounted) {
        return;
      }

      setState(() {
        _left = value;
      });
    });
  }

  @override
  void dispose() {
    _subscription.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Countdown')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('StreamBuilder')),
                ButtonSegment(value: 1, label: Text('Subscription')),
              ],
              selected: {_selected},
              onSelectionChanged: (selection) {
                setState(() {
                  _selected = selection.first;
                });
              },
            ),
          ),
          Expanded(
            child: Center(
              child: _selected == 0
                  ? StreamBuilder<int>(
                      stream: _stream,
                      builder: (context, snapshot) {
                        final value = snapshot.data ?? 10;

                        return Text(
                          '$value',
                          style: Theme.of(context).textTheme.displayLarge,
                        );
                      },
                    )
                  : Text(
                      '$_left',
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
