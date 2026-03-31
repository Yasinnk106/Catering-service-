import 'package:caterflow_app/app/theme/app_theme.dart';
import 'package:caterflow_app/features/catering/application/booking_draft.dart';
import 'package:caterflow_app/features/catering/domain/catering_models.dart';
import 'package:caterflow_app/shared/widgets/remote_food_image.dart';
import 'package:caterflow_app/shared/widgets/section_header.dart';
import 'package:flutter/material.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({
    super.key,
    required this.draft,
    required this.onReviewBooking,
  });

  final BookingDraft draft;
  final VoidCallback onReviewBooking;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: draft,
      builder: (context, _) {
        return SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
                sliver: SliverList.list(
                  children: [
                    Text(
                      'Menu',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Browse food-first cards, filter quickly, and build the event menu visually.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 22),
                    Card(
                      color: AppPalette.ink,
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${draft.selectedMenuCount} dishes selected',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(color: Colors.white),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Estimated menu total ${_formatCurrency(draft.menuTotal)} for ${draft.guestCount} guests.',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: Colors.white.withValues(alpha: 0.8),
                                  ),
                            ),
                            const SizedBox(height: 16),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: [
                                FilledButton(
                                  onPressed: onReviewBooking,
                                  style: FilledButton.styleFrom(
                                    backgroundColor: AppPalette.gold,
                                    foregroundColor: AppPalette.ink,
                                  ),
                                  child: const Text('Continue to booking'),
                                ),
                                OutlinedButton(
                                  onPressed: () {
                                    final addedDishes = draft.applyChefPicks();
                                    final message = addedDishes.isEmpty
                                        ? 'Chef picks are already in your menu.'
                                        : 'Chef picks added: ${addedDishes.map((dish) => dish.title).join(', ')}';

                                    ScaffoldMessenger.of(context)
                                      ..hideCurrentSnackBar()
                                      ..showSnackBar(
                                        SnackBar(content: Text(message)),
                                      );
                                  },
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.white,
                                    side: BorderSide(
                                      color: Colors.white.withValues(
                                        alpha: 0.2,
                                      ),
                                    ),
                                  ),
                                  child: const Text('Chef picks'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    const SectionHeader(
                      title: 'Menu filters',
                      subtitle:
                          'Switch dietary preferences without losing the visual browsing flow.',
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: MenuFilter.values.map((filter) {
                        return ChoiceChip(
                          label: Text(filter.label),
                          selected: draft.activeFilter == filter,
                          onSelected: (_) => draft.setFilter(filter),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 28),
                    const SectionHeader(
                      title: 'Menu cards',
                      subtitle:
                          'Each dish is presented as a premium card with image, price, and a direct add action.',
                    ),
                    const SizedBox(height: 28),
                    ...draft.filteredDishes.map(
                      (dish) => Padding(
                        padding: const EdgeInsets.only(bottom: 18),
                        child: _DishCard(
                          dish: dish,
                          isSelected: draft.isDishSelected(dish.id),
                          onToggle: () => draft.toggleDish(dish.id),
                        ),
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

class _DishCard extends StatelessWidget {
  const _DishCard({
    required this.dish,
    required this.isSelected,
    required this.onToggle,
  });

  final MenuDish dish;
  final bool isSelected;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RemoteFoodImage(
              imageUrl: dish.imageUrl,
              height: 210,
              width: double.infinity,
              borderRadius: const BorderRadius.all(Radius.circular(26)),
            ),
            const SizedBox(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        dish.title,
                        style: theme.textTheme.titleLarge,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(dish.description, style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  _formatCurrency(dish.pricePerGuest),
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: AppPalette.orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: dish.tags
                  .map(
                    (tag) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppPalette.canvas,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(tag, style: theme.textTheme.labelMedium),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                FilledButton.icon(
                  onPressed: onToggle,
                  icon: Icon(
                    isSelected ? Icons.check_circle_rounded : Icons.add_circle,
                  ),
                  label: Text(isSelected ? 'Added to menu' : 'Add to menu'),
                ),
                Text(
                  isSelected ? 'Included in booking' : 'Tap to add this dish',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

String _formatCurrency(double value) => '₹${value.toStringAsFixed(0)}';
