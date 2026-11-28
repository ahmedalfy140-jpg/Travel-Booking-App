import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.onProfileTap});

  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, traveler 👋',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Where to next?',
                style: TextStyle(
                  color: Color(0xFF20251F),
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
        ),
        Material(
          color: const Color(0xFFE5EBDD),
          shape: const CircleBorder(),
          child: IconButton(
            tooltip: 'Profile',
            onPressed: onProfileTap,
            icon: const Icon(
              Icons.person_outline_rounded,
              color: Color(0xFF426B50),
            ),
          ),
        ),
      ],
    );
  }
}
