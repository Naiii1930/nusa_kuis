
import 'package:flutter/material.dart';

import '../../../ui/core/motion.dart';

class BarWaktu extends StatefulWidget {
  final VoidCallback onWaktuHabis;
  final int nomorSoal;

  const BarWaktu({
    super.key,
    required this.onWaktuHabis,
    required this.nomorSoal,
  });

  @override
  State<BarWaktu> createState() => BarWaktuState();
}

class BarWaktuState extends State<BarWaktu>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _sudahHabis = false;

  void mulai() {
    _sudahHabis = false;
    _controller
      ..reset()
      ..forward();
  }

  void stop() {
    _controller.stop();
  }

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Motion.waktuKuis,
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && !_sudahHabis) {
        _sudahHabis = true;
        widget.onWaktuHabis();
      }
    });

    mulai();
  }

  @override
  void didUpdateWidget(covariant BarWaktu oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.nomorSoal != widget.nomorSoal) {
      mulai();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Waktu menjawab',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            Text(
              '15 detik',
              style: TextStyle(color: Colors.deepPurple),
            ),
          ],
        ),
        const SizedBox(height: 10),
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: LinearProgressIndicator(
                value: 1 - _controller.value,
                minHeight: 12,
                backgroundColor: Colors.deepPurple.shade100,
                valueColor: AlwaysStoppedAnimation<Color>(
                  _controller.value > 0.7
                      ? Colors.redAccent
                      : Colors.deepPurple,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
