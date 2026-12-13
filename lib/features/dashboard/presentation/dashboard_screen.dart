import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_saas_library/core/school_core/school_core.dart';

class AppDashboardScreen extends ConsumerWidget {
  final Color brandColor;
  final void Function(int moduleIndex) onOpenModule;

  const AppDashboardScreen({
    super.key,
    required this.brandColor,
    required this.onOpenModule,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(authProvider).session;
    final name = session?.fullName ?? 'User';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [brandColor, brandColor.withValues(alpha: 0.78)],
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome, $name',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Books catalogue, issue/return, fines & inventory',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.32,
          children: [
          KpiCard(label: 'Books', value: 'Catalogue', icon: Icons.menu_book_rounded, color: brandColor, subtitle: 'Titles'),
          KpiCard(label: 'Issued', value: 'Active', icon: Icons.swap_horiz_rounded, color: brandColor, subtitle: 'Loans'),
          KpiCard(label: 'Fines', value: 'Overdue', icon: Icons.gavel_rounded, color: brandColor, subtitle: 'Pending'),
          KpiCard(label: 'Inventory', value: 'Stock', icon: Icons.inventory_2_rounded, color: brandColor, subtitle: 'Shelves'),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'Modules',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        ModuleTile(title: 'Books', subtitle: 'Books catalogue management', icon: Icons.menu_book_rounded, color: brandColor, onTap: () => onOpenModule(0)),
        ModuleTile(title: 'Issue / Return', subtitle: 'Issued books & returns', icon: Icons.swap_horiz_rounded, color: brandColor, onTap: () => onOpenModule(1)),
        ModuleTile(title: 'Fines', subtitle: 'Overdue fine management', icon: Icons.gavel_rounded, color: brandColor, onTap: () => onOpenModule(2)),
        ModuleTile(title: 'Inventory', subtitle: 'RFID kiosk & stock status', icon: Icons.inventory_2_rounded, color: brandColor, onTap: () => onOpenModule(3)),
      ],
    );
  }
}
