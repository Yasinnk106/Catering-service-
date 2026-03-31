import 'package:caterflow_app/app/theme/app_theme.dart';
import 'package:caterflow_app/features/catering/application/booking_draft.dart';
import 'package:caterflow_app/features/catering/data/sample_catering_data.dart';
import 'package:caterflow_app/features/catering/domain/catering_models.dart';
import 'package:caterflow_app/shared/widgets/remote_food_image.dart';
import 'package:flutter/material.dart';

class BookingFlowScreen extends StatelessWidget {
  const BookingFlowScreen({super.key, required this.draft});

  final BookingDraft draft;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: draft,
      builder: (context, _) {
        return SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Booking',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'A shorter, clearer booking journey built around event details, menu, services, and review.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      height: 88,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: bookingSteps.length,
                        separatorBuilder: (_, index) =>
                            const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          final step = bookingSteps[index];
                          final isActive = draft.currentStep == index;
                          final isDone = draft.currentStep > index;
                          return _StepChip(
                            step: step,
                            isActive: isActive,
                            isDone: isDone,
                            onTap: () => draft.jumpToStep(index),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
                  child: Column(
                    children: [
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 260),
                        switchInCurve: Curves.easeOutCubic,
                        switchOutCurve: Curves.easeInCubic,
                        child: KeyedSubtree(
                          key: ValueKey(draft.currentStep),
                          child: _StepPanel(
                            draft: draft,
                            stepIndex: draft.currentStep,
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      _EstimateCard(draft: draft),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppPalette.ink.withValues(alpha: 0.08),
                      blurRadius: 26,
                      offset: const Offset(0, -12),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    if (draft.currentStep > 0)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: draft.previousStep,
                          child: const Text('Back'),
                        ),
                      ),
                    if (draft.currentStep > 0) const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: FilledButton(
                        onPressed: () => _handlePrimaryAction(context),
                        child: Text(_primaryButtonLabel),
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

  String get _primaryButtonLabel {
    switch (draft.currentStep) {
      case 0:
        return 'Choose menu';
      case 1:
        return draft.selectedMenuCount == 0
            ? 'Add dishes first'
            : 'Select services';
      case 2:
        return 'Review checkout';
      case 3:
        return 'Confirm booking';
      default:
        return 'Continue';
    }
  }

  void _handlePrimaryAction(BuildContext context) {
    if (draft.currentStep == 1 && draft.selectedMenuCount == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add at least one dish to continue.')),
      );
      return;
    }

    if (draft.currentStep == bookingSteps.length - 1) {
      showModalBottomSheet<void>(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (context) {
          return Container(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Booking request ready',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 10),
                Text(
                  'Your ${draft.selectedEvent.title.toLowerCase()} catering plan for ${draft.guestCount} guests is prepared with ${draft.selectedMenuCount} dishes and ${draft.selectedServices.length} service add-ons.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Close preview'),
                ),
              ],
            ),
          );
        },
      );
      return;
    }

    draft.nextStep();
  }
}

class _StepPanel extends StatelessWidget {
  const _StepPanel({required this.draft, required this.stepIndex});

  final BookingDraft draft;
  final int stepIndex;

  @override
  Widget build(BuildContext context) {
    switch (stepIndex) {
      case 0:
        return _EventDetailsStep(draft: draft);
      case 1:
        return _MenuSelectionStep(draft: draft);
      case 2:
        return _ServicesStep(draft: draft);
      case 3:
        return _CheckoutStep(draft: draft);
      default:
        return const SizedBox.shrink();
    }
  }
}

class _StepChip extends StatelessWidget {
  const _StepChip({
    required this.step,
    required this.isActive,
    required this.isDone,
    required this.onTap,
  });

  final BookingStep step;
  final bool isActive;
  final bool isDone;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final background = isActive
        ? AppPalette.orange
        : isDone
        ? AppPalette.gold
        : Colors.white;

    final foreground = isActive || isDone ? Colors.white : AppPalette.ink;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: 176,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppPalette.ink.withValues(alpha: isActive ? 0.12 : 0.05),
              blurRadius: 22,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.white.withValues(
                alpha: isActive || isDone ? 0.2 : 0.12,
              ),
              child: Icon(step.icon, size: 18, color: foreground),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    step.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(
                      context,
                    ).textTheme.labelMedium?.copyWith(color: foreground),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    step.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: foreground.withValues(alpha: 0.85),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EventDetailsStep extends StatelessWidget {
  const _EventDetailsStep({required this.draft});

  final BookingDraft draft;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Event details',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Select the event style, package, and guest count in one place so booking feels faster.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            ...eventCategories.map(
              (event) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _SelectableTile(
                  title: event.title,
                  subtitle: event.subtitle,
                  imageUrl: event.imageUrl,
                  selected: draft.selectedEventId == event.id,
                  onTap: () => draft.selectEvent(event.id),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Choose a package',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            ...cateringPackages.map(
              (package) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _SimpleOptionCard(
                  title: package.title,
                  subtitle:
                      '${package.guestRange} • ${_formatCurrency(package.basePrice)}',
                  selected: draft.selectedPackageId == package.id,
                  onTap: () => draft.selectPackage(package.id),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuSelectionStep extends StatelessWidget {
  const _MenuSelectionStep({required this.draft});

  final BookingDraft draft;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose the menu',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Tap dishes to add or remove them. Filters keep the menu tailored to guest preferences.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: MenuFilter.values.map((filter) {
                return ChoiceChip(
                  label: Text(filter.label),
                  selected: draft.activeFilter == filter,
                  onSelected: (_) => draft.setFilter(filter),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),
            ...draft.filteredDishes.map(
              (dish) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _SimpleOptionCard(
                  title: dish.title,
                  subtitle:
                      '${dish.tags.first} • ${_formatCurrency(dish.pricePerGuest)} per guest',
                  selected: draft.isDishSelected(dish.id),
                  onTap: () => draft.toggleDish(dish.id),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text('Guest count', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              'This updates food quantities and service recommendations automatically.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            Center(
              child: Text(
                '${draft.guestCount}',
                style: Theme.of(
                  context,
                ).textTheme.displayLarge?.copyWith(color: AppPalette.orange),
              ),
            ),
            const SizedBox(height: 12),
            Slider(
              value: draft.guestCount.toDouble(),
              min: 20,
              max: 400,
              divisions: 38,
              activeColor: AppPalette.orange,
              inactiveColor: AppPalette.cream,
              onChanged: draft.setGuestCount,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [60, 120, 180, 250].map((count) {
                final selected = draft.guestCount == count;
                return ChoiceChip(
                  label: Text('$count guests'),
                  selected: selected,
                  onSelected: (_) => draft.setGuestCount(count.toDouble()),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServicesStep extends StatelessWidget {
  const _ServicesStep({required this.draft});

  final BookingDraft draft;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select services',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Staff, equipment, and coordination can be layered onto the event based on scale.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            ...serviceOptions.map(
              (service) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(24),
                  onTap: () => draft.toggleService(service.id),
                  child: Ink(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: draft.isServiceSelected(service.id)
                          ? AppPalette.cream
                          : AppPalette.canvas,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: draft.isServiceSelected(service.id)
                            ? AppPalette.orange
                            : Colors.transparent,
                      ),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: AppPalette.orange.withValues(
                            alpha: 0.12,
                          ),
                          child: Icon(service.icon, color: AppPalette.orange),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                service.title,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                service.description,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          _formatCurrency(service.startingFee),
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(color: AppPalette.orange),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CheckoutStep extends StatelessWidget {
  const _CheckoutStep({required this.draft});

  final BookingDraft draft;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Checkout', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(
              'A final visual summary before you send the booking request.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            _CheckoutHero(draft: draft),
            const SizedBox(height: 18),
            _SummaryRow(label: 'Event', value: draft.selectedEvent.title),
            _SummaryRow(label: 'Package', value: draft.selectedPackage.title),
            _SummaryRow(label: 'Guests', value: '${draft.guestCount}'),
            _SummaryRow(
              label: 'Services',
              value: draft.selectedServices.isEmpty
                  ? 'None selected'
                  : draft.selectedServices.map((item) => item.title).join(', '),
            ),
            const SizedBox(height: 14),
            Text('Selected dishes', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: draft.selectedDishes
                  .map(
                    (dish) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppPalette.cream,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        dish.title,
                        style: theme.textTheme.labelMedium,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _CheckoutHero extends StatelessWidget {
  const _CheckoutHero({required this.draft});

  final BookingDraft draft;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        RemoteFoodImage(
          imageUrl: draft.selectedEvent.imageUrl,
          height: 180,
          width: double.infinity,
          borderRadius: const BorderRadius.all(Radius.circular(26)),
        ),
        Container(
          height: 180,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            gradient: LinearGradient(
              colors: [
                AppPalette.ink.withValues(alpha: 0.58),
                AppPalette.ink.withValues(alpha: 0.1),
              ],
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
            ),
          ),
        ),
        Positioned(
          left: 18,
          right: 18,
          bottom: 18,
          child: Text(
            '${draft.selectedEvent.title} catering, ${draft.guestCount} guests',
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(color: Colors.white),
          ),
        ),
      ],
    );
  }
}

class _EstimateCard extends StatelessWidget {
  const _EstimateCard({required this.draft});

  final BookingDraft draft;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Estimated cost', style: theme.textTheme.titleLarge),
            const SizedBox(height: 16),
            _SummaryRow(
              label: 'Package base',
              value: _formatCurrency(draft.selectedPackage.basePrice),
            ),
            _SummaryRow(
              label: 'Menu total',
              value: _formatCurrency(draft.menuTotal),
            ),
            _SummaryRow(
              label: 'Services',
              value: _formatCurrency(draft.servicesTotal),
            ),
            const Divider(height: 28),
            _SummaryRow(
              label: 'Total estimate',
              value: _formatCurrency(draft.totalEstimate),
              emphasize: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = emphasize
        ? theme.textTheme.titleLarge?.copyWith(color: AppPalette.orange)
        : theme.textTheme.bodyLarge;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
          const SizedBox(width: 16),
          Flexible(
            child: Text(value, textAlign: TextAlign.right, style: style),
          ),
        ],
      ),
    );
  }
}

class _SelectableTile extends StatelessWidget {
  const _SelectableTile({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String imageUrl;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: Ink(
        decoration: BoxDecoration(
          color: selected ? AppPalette.cream : AppPalette.canvas,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected ? AppPalette.orange : Colors.transparent,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              RemoteFoodImage(
                imageUrl: imageUrl,
                height: 72,
                width: 72,
                borderRadius: const BorderRadius.all(Radius.circular(18)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SimpleOptionCard extends StatelessWidget {
  const _SimpleOptionCard({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? AppPalette.cream : AppPalette.canvas,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected ? AppPalette.orange : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Icon(
              selected
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: selected ? AppPalette.orange : AppPalette.muted,
            ),
          ],
        ),
      ),
    );
  }
}

String _formatCurrency(double value) => '₹${value.toStringAsFixed(0)}';
