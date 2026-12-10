import 'package:flutter/material.dart';

class FilterRow extends StatelessWidget {
  const FilterRow({super.key, required this.city});

  final String? city;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: Row(
        children: [
          const Icon(Icons.location_city, size: 18),
          const SizedBox(width: 8),
          Text(city == null ? 'City: All' : 'City: $city'),
        ],
      ),
    );
  }
}
