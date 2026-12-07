import 'package:flutter/material.dart';
import '../models/saved_plan.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/date_helpers.dart';
import '../widgets/dialogs.dart';
import '../widgets/empty_state.dart';
import '../widgets/screen_header.dart';

class SavedPage extends StatelessWidget {
  final AppState state;
  const SavedPage({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        return SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ScreenHeader(
                title: 'Saved plans',
                subtitle: state.plans.isEmpty ? 'Keep the weeks you like' : '${state.plans.length} saved',
                actions: [
                  FilledButton.icon(
                    onPressed: () => promptSave(context, state),
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Save current'),
                  ),
                ],
              ),
              Expanded(
                child: state.plans.isEmpty
                    ? const EmptyState(
                        icon: Icons.bookmark_border,
                        title: 'Nothing saved yet',
                        body: "Save this week's menu and bring it back any time.",
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                        itemCount: state.plans.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, i) => _PlanCard(plan: state.plans[i], state: state),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PlanCard extends StatelessWidget {
  final SavedPlan plan;
  final AppState state;
  const _PlanCard({required this.plan, required this.state});

  @override
  Widget build(BuildContext context) {
    final sunday = plan.week[0];
    return Container(
      decoration: cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(plan.name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: ink)),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: 'Delete',
                icon: const Icon(Icons.delete_outline, color: muted),
                onPressed: () async {
                  if (await confirm(context, 'Delete plan?', '"${plan.name}" will be removed.', 'Delete')) {
                    state.deletePlan(plan);
                  }
                },
              ),
            ],
          ),
          Text('Saved ${shortDate(plan.savedAt)}  ·  21 meals', style: const TextStyle(color: muted, fontSize: 13)),
          const SizedBox(height: 10),
          Text(
            'Sunday: ${sunday['Morning']!.main}, ${sunday['Afternoon']!.main}, ${sunday['Night']!.main}',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: ink, fontSize: 14, height: 1.35),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: forest,
              side: const BorderSide(color: forest),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () async {
              final ok = await confirm(context, 'Use this plan?', 'It will replace your current week.', 'Use plan');
              if (ok && context.mounted) {
                state.usePlan(plan);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Plan loaded. Open the Week tab.'), behavior: SnackBarBehavior.floating),
                );
              }
            },
            child: const Text('Use this plan'),
          ),
        ],
      ),
    );
  }
}
