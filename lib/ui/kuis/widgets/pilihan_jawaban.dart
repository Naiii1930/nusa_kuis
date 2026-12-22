
import 'package:flutter/material.dart';

import '../../../ui/core/motion.dart';

class PilihanJawaban extends StatelessWidget {
  final String teks;
  final bool dipilih;
  final bool sudahMenjawab;
  final bool benar;
  final VoidCallback onTap;

  const PilihanJawaban({
    super.key,
    required this.teks,
    required this.dipilih,
    required this.sudahMenjawab,
    required this.benar,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color warna = Colors.white;
    Color warnaBorder = const Color(0xFFE3E0F5);
    Color warnaTeks = const Color(0xFF292542);
    IconData? ikon;

    if (sudahMenjawab && benar) {
      warna = const Color(0xFFD8F8E5);
      warnaBorder = Colors.green;
      warnaTeks = Colors.green.shade900;
      ikon = Icons.check_circle;
    } else if (sudahMenjawab && dipilih && !benar) {
      warna = const Color(0xFFFFE0E0);
      warnaBorder = Colors.red;
      warnaTeks = Colors.red.shade900;
      ikon = Icons.cancel;
    }

    return AnimatedContainer(
      duration: Motion.duration(context, milliseconds: 300),
      curve: Motion.curve,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: warna,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: warnaBorder, width: 1.5),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: sudahMenjawab ? null : onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 17,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    teks,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: warnaTeks,
                    ),
                  ),
                ),
                if (ikon != null)
                  Icon(ikon, color: warnaTeks),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
