import 'package:flutter/material.dart';

/// Status bar widget matching HTML design
/// Shows time on left and signal icons on right
class StatusBar extends StatelessWidget {
  const StatusBar({super.key});

  String _formatTime() {
    final now = DateTime.now();
    final hour = now.hour.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final timeString = _formatTime();

    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        bottom: false,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Time display
              Text(
                timeString,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14.0,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                ),
              ),
              // Signal icons
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Signal/wifi icons - simplified representation
                  _SignalIcon(),
                  const SizedBox(width: 4),
                  _SignalIcon(),
                  const SizedBox(width: 4),
                  _SignalIcon(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Individual signal icon widget
class _SignalIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16.0,
      height: 16.0,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}

