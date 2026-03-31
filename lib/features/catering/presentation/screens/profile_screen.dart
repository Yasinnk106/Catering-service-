import 'package:caterflow_app/app/theme/app_theme.dart';
import 'package:caterflow_app/features/catering/application/booking_draft.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.draft,
    required this.displayName,
    required this.email,
    required this.onResumeBooking,
    required this.onSignOut,
  });

  final BookingDraft draft;
  final String displayName;
  final String email;
  final void Function([int step]) onResumeBooking;
  final VoidCallback onSignOut;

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
                                'Profile',
                                style: theme.textTheme.displayMedium,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Account details, saved preferences, and your active catering plan in one place.',
                                style: theme.textTheme.bodyMedium,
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
                          child: const Icon(Icons.settings_outlined),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _ProfileHeroCard(
                      draft: draft,
                      displayName: displayName,
                      email: email,
                      onSignOut: onSignOut,
                    ),
                    const SizedBox(height: 24),
                    _CurrentPlanningCard(
                      draft: draft,
                      onResumeBooking: () => onResumeBooking(draft.currentStep),
                    ),
                    const SizedBox(height: 24),
                    _SectionTitle(
                      title: 'Saved preferences',
                      subtitle:
                          'The choices you use most for food, service style, and event setup.',
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        _PreferenceChip(
                          label: draft.selectedEvent.title,
                          icon: Icons.celebration_outlined,
                        ),
                        _PreferenceChip(
                          label: draft.selectedPackage.title,
                          icon: Icons.workspace_premium_outlined,
                        ),
                        _PreferenceChip(
                          label: '${draft.guestCount} guests',
                          icon: Icons.groups_outlined,
                        ),
                        _PreferenceChip(
                          label: '${draft.selectedMenuCount} favorite dishes',
                          icon: Icons.restaurant_menu_outlined,
                        ),
                        _PreferenceChip(
                          label:
                              '${draft.selectedServices.length} add-on services',
                          icon: Icons.design_services_outlined,
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    const _SectionTitle(
                      title: 'Account tools',
                      subtitle:
                          'Everything tied to planning, billing, venues, and post-booking support.',
                    ),
                    const SizedBox(height: 14),
                    const _ActionCard(
                      title: 'Billing and invoices',
                      subtitle:
                          'Manage tax details, payment methods, and event receipts.',
                      icon: Icons.receipt_long_outlined,
                    ),
                    const SizedBox(height: 12),
                    const _ActionCard(
                      title: 'Saved venues',
                      subtitle:
                          'Keep venue notes, access windows, and service instructions ready.',
                      icon: Icons.location_on_outlined,
                    ),
                    const SizedBox(height: 12),
                    const _ActionCard(
                      title: 'Support and concierge',
                      subtitle:
                          'Reach the catering desk for menu questions and last-minute changes.',
                      icon: Icons.support_agent_outlined,
                    ),
                    const SizedBox(height: 28),
                    const _SectionTitle(
                      title: 'Session',
                      subtitle:
                          'Manage access to your account and return safely to the sign-in screen.',
                    ),
                    const SizedBox(height: 14),
                    _LogoutCard(onSignOut: onSignOut),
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

class _ProfileHeroCard extends StatelessWidget {
  const _ProfileHeroCard({
    required this.draft,
    required this.displayName,
    required this.email,
    required this.onSignOut,
  });

  final BookingDraft draft;
  final String displayName;
  final String email;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: AppPalette.ink,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppPalette.gold, AppPalette.orange],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Icon(
                    Icons.person_rounded,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        displayName,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        email,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.82),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'Gold tier',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: AppPalette.gold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Preferred event style: ${draft.selectedEvent.title}',
              style: theme.textTheme.titleLarge?.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 8),
            Text(
              'Your account keeps menu preferences, service choices, and active bookings aligned so planning stays fast.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white.withValues(alpha: 0.84),
              ),
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    backgroundColor: AppPalette.gold,
                    foregroundColor: AppPalette.ink,
                  ),
                  child: const Text('Manage account'),
                ),
                OutlinedButton.icon(
                  onPressed: onSignOut,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: BorderSide(
                      color: Colors.white.withValues(alpha: 0.18),
                    ),
                  ),
                  icon: const Icon(Icons.logout_rounded),
                  label: const Text('Sign out'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CurrentPlanningCard extends StatelessWidget {
  const _CurrentPlanningCard({
    required this.draft,
    required this.onResumeBooking,
  });

  final BookingDraft draft;
  final VoidCallback onResumeBooking;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Current planning', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(
              'A live view of the event you are currently shaping in the booking flow.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            _PlanningRow(label: 'Event', value: draft.selectedEvent.title),
            _PlanningRow(label: 'Package', value: draft.selectedPackage.title),
            _PlanningRow(label: 'Guests', value: '${draft.guestCount}'),
            _PlanningRow(
              label: 'Menu',
              value: '${draft.selectedMenuCount} dishes selected',
            ),
            _PlanningRow(
              label: 'Services',
              value: draft.selectedServices.isEmpty
                  ? 'No services selected'
                  : '${draft.selectedServices.length} active add-ons',
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                FilledButton(
                  onPressed: onResumeBooking,
                  child: const Text('Resume booking'),
                ),
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('Contact concierge'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PlanningRow extends StatelessWidget {
  const _PlanningRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: theme.textTheme.titleMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _PreferenceChip extends StatelessWidget {
  const _PreferenceChip({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: AppPalette.orange),
          const SizedBox(width: 8),
          Flexible(child: Text(label, style: theme.textTheme.labelMedium)),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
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
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(28),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: AppPalette.cream,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: AppPalette.orange),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(subtitle, style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              const Icon(Icons.chevron_right_rounded, color: AppPalette.muted),
            ],
          ),
        ),
      ),
    );
  }
}

class _LogoutCard extends StatelessWidget {
  const _LogoutCard({required this.onSignOut});

  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: const Color(0xFFFFF1ED),
      child: InkWell(
        borderRadius: BorderRadius.circular(28),
        onTap: onSignOut,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: AppPalette.terracotta.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.logout_rounded,
                  color: AppPalette.terracotta,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Log out',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: AppPalette.terracotta,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'End this session and go back to the premium sign-in page.',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppPalette.terracotta,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.headlineMedium),
        const SizedBox(height: 8),
        Text(subtitle, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}
