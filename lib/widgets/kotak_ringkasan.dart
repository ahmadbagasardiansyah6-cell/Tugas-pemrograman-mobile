import 'package:flutter/material.dart';

/// Kotak angka ringkasan di Dashboard.
class KotakRingkasan extends StatelessWidget {
  const KotakRingkasan({
    super.key,
    required this.label,
    required this.nilai,
    required this.ikon,
  });

  final String label;
  final String nilai;
  final IconData ikon;

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: warna.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(ikon, color: warna.primary),
          const SizedBox(height: 8),
          Text(
            nilai,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          Text(label),
        ],
      ),
    );
  }
}
