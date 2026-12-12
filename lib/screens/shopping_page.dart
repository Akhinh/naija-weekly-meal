import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/shopping_list.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state.dart';
import '../widgets/screen_header.dart';

class ShoppingPage extends StatelessWidget {
  final AppState state;
  const ShoppingPage({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final items = buildShoppingList(state.week);
        final missing = dishesMissingIngredients(state.week);
        bool isDone(ShoppingItem i) => state.shoppingChecked.contains(i.key);
        final ordered = [...items.where((i) => !isDone(i)), ...items.where(isDone)];
        final done = items.where(isDone).length;

        return SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ScreenHeader(
                title: 'Shopping list',
                subtitle: items.isEmpty ? 'For this week\'s menu' : '$done of ${items.length} ticked  ·  this week\'s menu',
                actions: [
                  IconButton(
                    tooltip: 'Copy list',
                    icon: const Icon(Icons.copy_all_outlined),
                    onPressed: items.isEmpty
                        ? null
                        : () async {
                            final text = ordered.where((i) => !isDone(i)).map((i) => '- ${i.name}').join('\n');
                            await Clipboard.setData(ClipboardData(text: text));
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Remaining items copied'), behavior: SnackBarBehavior.floating),
                              );
                            }
                          },
                  ),
                  if (done > 0)
                    IconButton(tooltip: 'Clear ticks', icon: const Icon(Icons.restart_alt), onPressed: state.clearShopping),
                ],
              ),
              Expanded(
                child: items.isEmpty
                    ? const EmptyState(
                        icon: Icons.shopping_basket_outlined,
                        title: 'Nothing to buy yet',
                        body: 'Ingredients for this week\'s meals will appear here.',
                      )
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                        children: [
                          Container(
                            clipBehavior: Clip.antiAlias,
                            decoration: cardDecoration(),
                            child: Column(
                              children: [
                                for (var i = 0; i < ordered.length; i++) ...[
                                  if (i > 0) const Divider(height: 1, color: line),
                                  _ShoppingRow(
                                    item: ordered[i],
                                    checked: isDone(ordered[i]),
                                    onToggle: () => state.toggleShopping(ordered[i].key),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          if (missing.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.fromLTRB(4, 16, 4, 0),
                              child: Text(
                                'No ingredients listed yet for: ${missing.join(', ')}',
                                style: const TextStyle(color: muted, fontSize: 13, height: 1.4),
                              ),
                            ),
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

class _ShoppingRow extends StatelessWidget {
  final ShoppingItem item;
  final bool checked;
  final VoidCallback onToggle;
  const _ShoppingRow({required this.item, required this.checked, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
        child: Row(
          children: [
            Checkbox(value: checked, onChanged: (_) => onToggle(), activeColor: forest, visualDensity: VisualDensity.compact),
            const SizedBox(width: 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: TextStyle(
                      fontSize: 16,
                      color: checked ? muted : ink,
                      decoration: checked ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  Text(item.meals.join(', '), maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: muted)),
                ],
              ),
            ),
            if (item.count > 1)
              Container(
                margin: const EdgeInsets.only(left: 8),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: sage, borderRadius: BorderRadius.circular(10)),
                child: Text('${item.count} meals', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: forest)),
              ),
          ],
        ),
      ),
    );
  }
}
