import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state.dart';
import '../widgets/dish_detail_sheet.dart';
import '../widgets/food_image.dart';
import '../widgets/heart_button.dart';
import '../widgets/screen_header.dart';

class FavouritesPage extends StatelessWidget {
  final AppState state;
  const FavouritesPage({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final favs = state.favourites.toList()..sort();
        return SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ScreenHeader(
                title: 'Favourites',
                subtitle: favs.isEmpty ? 'Dishes you love, in one place' : '${favs.length} saved ${favs.length == 1 ? 'dish' : 'dishes'}',
              ),
              Expanded(
                child: favs.isEmpty
                    ? const EmptyState(
                        icon: Icons.favorite_border,
                        title: 'No favourites yet',
                        body: 'Tap the heart on any meal in your week to keep it here.',
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.82,
                        ),
                        itemCount: favs.length,
                        itemBuilder: (context, i) => _FavouriteTile(food: favs[i], state: state),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FavouriteTile extends StatelessWidget {
  final String food;
  final AppState state;
  const _FavouriteTile({required this.food, required this.state});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showDishDetail(context, state, food),
      child: Container(
      clipBehavior: Clip.antiAlias,
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                FoodImage(food: food, height: double.infinity),
                Positioned(right: 8, top: 8, child: HeartButton(on: true, onTap: () => state.toggleFavourite(food))),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              food,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: ink, height: 1.25),
            ),
          ),
        ],
      ),
    ));
  }
}
