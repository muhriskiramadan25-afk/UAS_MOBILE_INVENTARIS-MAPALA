import 'package:flutter/material.dart';

class LabelChip extends StatelessWidget {
  final String teks;
  final MaterialColor warna;
  const LabelChip(this.teks, this.warna, {super.key});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        decoration: BoxDecoration(
          color: warna.shade100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          teks,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: warna.shade800,
          ),
        ),
      );
}
