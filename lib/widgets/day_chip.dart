import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class DayChip extends StatelessWidget {
  final String letter;
  final DateTime date;
  final bool selected;
  final bool isToday;
  final VoidCallback onTap;
  const DayChip({
    super.key,
    required this.letter,
    required this.date,
    required this.selected,
    required this.isToday,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? forest : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: selected ? forest : line),
        ),
        child: Column(
          children: [
            Text(letter, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: selected ? Colors.white70 : muted)),
            const SizedBox(height: 4),
            Text('${date.day}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: selected ? Colors.white : ink)),
            const SizedBox(height: 4),
            Container(
              width: 5,
              height: 5,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isToday ? (selected ? Colors.white : ochre) : Colors.transparent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
