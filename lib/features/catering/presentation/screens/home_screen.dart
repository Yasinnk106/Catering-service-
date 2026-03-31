import 'package:caterflow_app/app/theme/app_theme.dart';
import 'package:caterflow_app/features/catering/application/booking_draft.dart';
import 'package:caterflow_app/features/catering/data/sample_catering_data.dart';
import 'package:caterflow_app/features/catering/domain/catering_models.dart';
import 'package:caterflow_app/shared/widgets/remote_food_image.dart';
import 'package:caterflow_app/shared/widgets/section_header.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.draft,
    required this.onExploreMenu,
    required this.onStartBooking,
  });

  final BookingDraft draft;
  final VoidCallback onExploreMenu;
  final void Function([int step]) onStartBooking;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'CaterFlow',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  color: AppPalette.orange,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Events designed around food, service, and the booking experience.',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.headlineLarge,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: AppPalette.ink.withValues(alpha: 0.06),
                                blurRadius: 24,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.notifications_none_rounded),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _HeroBanner(
                      packageTitle: draft.selectedPackage.title,
                      packagePrice: _formatCurrency(
                        draft.selectedPackage.basePrice,
                      ),
                      onExploreMenu: onExploreMenu,
                      onStartBooking: () => onStartBooking(0),
                    ),
                    const SizedBox(height: 28),
                    Card(
                      color: AppPalette.ink,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Events',
                                    style: theme.textTheme.labelMedium
                                        ?.copyWith(color: AppPalette.gold),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    'Choose the event style first. Menu and booking adapt from there.',
                                    style: theme.textTheme.titleLarge?.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 14),
                            FilledButton(
                              onPressed: () => onStartBooking(0),
                              style: FilledButton.styleFrom(
                                backgroundColor: AppPalette.gold,
                                foregroundColor: AppPalette.ink,
                              ),
                              child: const Text('Book now'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      height: 160,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: const [
                          _QuickStatCard(
                            title: 'Chef tasting',
                            subtitle: 'Pre-event curation',
                            icon: Icons.restaurant,
                          ),
                          SizedBox(width: 14),
                          _QuickStatCard(
                            title: 'Styled setup',
                            subtitle: 'Warm service details',
                            icon: Icons.table_restaurant,
                          ),
                          SizedBox(width: 14),
                          _QuickStatCard(
                            title: 'Clear booking',
                            subtitle: 'Events, menu, booking',
                            icon: Icons.fact_check_outlined,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    const SectionHeader(
                      title: 'Event categories',
                      subtitle:
                          'Start with the event style, then let the menu and service adapt around it.',
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      height: 214,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: eventCategories.length,
                        separatorBuilder: (_, index) =>
                            const SizedBox(width: 16),
                        itemBuilder: (context, index) {
                          final category = eventCategories[index];
                          final isSelected =
                              category.id == draft.selectedEventId;
                          return _EventCategoryCard(
                            category: category,
                            isSelected: isSelected,
                            onTap: () => draft.selectEvent(category.id),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 32),
                    SectionHeader(
                      title: 'Signature experiences',
                      subtitle:
                          'Food-led packages that already feel like finished events, not generic plans.',
                      actionLabel: 'Open booking',
                      onAction: () => onStartBooking(0),
                    ),
                    const SizedBox(height: 18),
                    ...cateringPackages.map(
                      (package) => Padding(
                        padding: const EdgeInsets.only(bottom: 18),
                        child: _PackageCard(
                          package: package,
                          isSelected: package.id == draft.selectedPackageId,
                          onSelect: () => draft.selectPackage(package.id),
                          onBookNow: () {
                            draft.selectPackage(package.id);
                            onStartBooking(0);
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const SectionHeader(
                      title: 'Booking overview',
                      subtitle:
                          'Everything important, simplified into one visual summary.',
                    ),
                    const SizedBox(height: 18),
                    _BookingSnapshotCard(draft: draft),
                    const SizedBox(height: 22),
                    const SectionHeader(
                      title: 'Booking flow',
                      subtitle:
                          'A short, intuitive journey from event details to review.',
                    ),
                    const SizedBox(height: 16),
                    const _JourneyCard(),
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

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({
    required this.packageTitle,
    required this.packagePrice,
    required this.onExploreMenu,
    required this.onStartBooking,
  });

  final String packageTitle;
  final String packagePrice;
  final VoidCallback onExploreMenu;
  final VoidCallback onStartBooking;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Stack(
      children: [
        const RemoteFoodImage(
          imageUrl:
              'https://images.unsplash.com/photo-1528605105345-5344ea20e269?auto=format&fit=crop&w=1200&q=80',
          height: 360,
          borderRadius: BorderRadius.all(Radius.circular(34)),
        ),
        Container(
          height: 360,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(34),
            gradient: LinearGradient(
              colors: [
                AppPalette.ink.withValues(alpha: 0.7),
                AppPalette.ink.withValues(alpha: 0.15),
              ],
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
            ),
          ),
        ),
        Positioned(
          left: 24,
          right: 24,
          bottom: 24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'Most booked package: $packageTitle',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Premium catering for weddings, offices, birthdays, and everything in between.',
                style: theme.textTheme.displayMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Start with $packagePrice, then shape menu, services, and guest experience in a few clear steps.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: Colors.white.withValues(alpha: 0.88),
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  FilledButton(
                    onPressed: onStartBooking,
                    child: const Text('Start booking'),
                  ),
                  OutlinedButton(
                    onPressed: onExploreMenu,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: Colors.white.withValues(alpha: 0.35),
                      ),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Explore menu'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _EventCategoryCard extends StatelessWidget {
  const _EventCategoryCard({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  final EventCategory category;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: 260,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: isSelected ? category.accentColor : Colors.transparent,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: AppPalette.ink.withValues(alpha: isSelected ? 0.12 : 0.05),
              blurRadius: 26,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  RemoteFoodImage(
                    imageUrl: category.imageUrl,
                    height: 88,
                    width: double.infinity,
                    borderRadius: const BorderRadius.all(Radius.circular(22)),
                  ),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: category.accentColor.withValues(
                        alpha: 0.9,
                      ),
                      child: Icon(category.icon, color: Colors.white, size: 18),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                category.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                category.subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PackageCard extends StatelessWidget {
  const _PackageCard({
    required this.package,
    required this.isSelected,
    required this.onSelect,
    required this.onBookNow,
  });

  final CateringPackage package;
  final bool isSelected;
  final VoidCallback onSelect;
  final VoidCallback onBookNow;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                RemoteFoodImage(
                  imageUrl: package.imageUrl,
                  height: 210,
                  width: double.infinity,
                  borderRadius: const BorderRadius.all(Radius.circular(26)),
                ),
                Positioned(
                  top: 16,
                  left: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      package.guestRange,
                      style: theme.textTheme.labelMedium,
                    ),
                  ),
                ),
              ],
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
                        package.title,
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(package.subtitle, style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppPalette.cream,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _formatCurrency(package.basePrice),
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppPalette.orange,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: package.highlights
                  .map(
                    (highlight) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppPalette.canvas,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        highlight,
                        style: theme.textTheme.labelMedium,
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                FilledButton(
                  onPressed: onBookNow,
                  child: Text(isSelected ? 'Continue booking' : 'Book package'),
                ),
                OutlinedButton(
                  onPressed: onSelect,
                  child: Text(isSelected ? 'Selected' : 'Choose package'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BookingSnapshotCard extends StatelessWidget {
  const _BookingSnapshotCard({required this.draft});

  final BookingDraft draft;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${draft.selectedEvent.title} event in progress',
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Package ${draft.selectedPackage.title}, ${draft.guestCount} guests, ${draft.selectedMenuCount} dishes selected.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _InfoChip(
                  icon: Icons.groups_rounded,
                  label: '${draft.guestCount} guests',
                ),
                _InfoChip(
                  icon: Icons.restaurant_rounded,
                  label: '${draft.selectedMenuCount} dishes',
                ),
                _InfoChip(
                  icon: Icons.design_services_rounded,
                  label: '${draft.selectedServices.length} services',
                ),
                _InfoChip(
                  icon: Icons.payments_rounded,
                  label: _formatCurrency(draft.totalEstimate),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppPalette.cream,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: AppPalette.orange),
          const SizedBox(width: 8),
          Text(label, style: theme.textTheme.labelMedium),
        ],
      ),
    );
  }
}

class _QuickStatCard extends StatelessWidget {
  const _QuickStatCard({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 168,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppPalette.ink.withValues(alpha: 0.05),
            blurRadius: 22,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: AppPalette.cream,
            child: Icon(icon, color: AppPalette.orange),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.3),
          ),
        ],
      ),
    );
  }
}

class _JourneyCard extends StatelessWidget {
  const _JourneyCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const steps = [
      ('Events', 'Pick the occasion and guest scale'),
      ('Menu', 'Choose dishes with visual cards'),
      ('Booking', 'Select services and review'),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            for (var i = 0; i < steps.length; i++) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppPalette.cream,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      '${i + 1}',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: AppPalette.orange,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(steps[i].$1, style: theme.textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text(steps[i].$2, style: theme.textTheme.bodyMedium),
                      ],
                    ),
                  ),
                ],
              ),
              if (i != steps.length - 1) const SizedBox(height: 16),
            ],
          ],
        ),
      ),
    );
  }
}

String _formatCurrency(double value) => '₹${value.toStringAsFixed(0)}';
