import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class HeartButton extends StatelessWidget {
  final bool on;
  final VoidCallback onTap;
  const HeartButton({super.key, required this.on, required this.onTap});

  @override
  Widget build(BuildContext context) => Material(
        color: const Color(0xEBFFFFFF),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Icon(
              on ? Icons.favorite : Icons.favorite_border,
              size: 20,
              color: on ? const Color(0xFFC0392B) : ink,
            ),
          ),
        ),
      );
}
