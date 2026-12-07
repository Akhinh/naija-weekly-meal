import 'package:flutter/material.dart';
import '../data/food_pool.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/date_helpers.dart';
import '../widgets/day_chip.dart';
import '../widgets/dialogs.dart';
import '../widgets/meal_card.dart';
import '../widgets/screen_header.dart';

class WeekPage extends StatefulWidget {
  final AppState state;
  const WeekPage({super.key, required this.state});

  @override
  State<WeekPage> createState() => _WeekPageState();
}

class _WeekPageState extends State<WeekPage> {
  int selected = DateTime.now().weekday % 7;

  @override
  Widget build(BuildContext context) {
    final s = widget.state;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) {
        final today = DateTime.now();
        return SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ScreenHeader(
                title: 'This week',
                subtitle: '${shortDate(s.weekStart)} to ${shortDate(addDays(s.weekStart, 6))}',
                actions: [
                  IconButton(
                    tooltip: 'Save plan',
                    icon: const Icon(Icons.bookmark_add_outlined),
                    onPressed: () => promptSave(context, s),
                  ),
                  IconButton(
                    tooltip: 'New suggestions',
                    icon: const Icon(Icons.autorenew),
                    onPressed: () async {
                      final ok = await confirm(
                        context,
                        'Generate a new week?',
                        'This replaces the current suggestions. Save the plan first if you want to keep it.',
                        'Generate',
                      );
                      if (ok) s.newWeek();
                    },
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    for (var i = 0; i < 7; i++)
                      Expanded(
                        child: DayChip(
                          letter: dayLetters[i],
                          date: addDays(s.weekStart, i),
                          selected: selected == i,
                          isToday: DateUtils.isSameDay(addDays(s.weekStart, i), today),
                          onTap: () => setState(() => selected = i),
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 4, bottom: 12),
                      child: Text(dayNames[selected], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: ink)),
                    ),
                    for (final slot in slots) MealCard(slot: slot, meal: s.week[selected][slot]!, state: s),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
