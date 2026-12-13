import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_saas_transport/core/school_core/school_core.dart';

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
                'Vehicles, drivers, routes, live GPS & pickup/drop logs',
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
          KpiCard(label: 'Vehicles', value: 'Fleet', icon: Icons.directions_bus_filled_rounded, color: brandColor, subtitle: 'Active'),
          KpiCard(label: 'Drivers', value: 'Crew', icon: Icons.person_pin_circle_rounded, color: brandColor, subtitle: 'Assigned'),
          KpiCard(label: 'Routes', value: 'Stops', icon: Icons.alt_route_rounded, color: brandColor, subtitle: 'Mapped'),
          KpiCard(label: 'GPS Live', value: 'Tracking', icon: Icons.gps_fixed_rounded, color: brandColor, subtitle: 'Telemetry'),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'Modules',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        ModuleTile(title: 'Vehicles', subtitle: 'Vehicle management', icon: Icons.directions_bus_filled_rounded, color: brandColor, onTap: () => onOpenModule(0)),
        ModuleTile(title: 'Drivers', subtitle: 'Driver management', icon: Icons.badge_rounded, color: brandColor, onTap: () => onOpenModule(1)),
        ModuleTile(title: 'Routes', subtitle: 'Route & stop management', icon: Icons.alt_route_rounded, color: brandColor, onTap: () => onOpenModule(2)),
        ModuleTile(title: 'GPS Tracking', subtitle: 'Live telemetry status', icon: Icons.gps_fixed_rounded, color: brandColor, onTap: () => onOpenModule(3)),
        ModuleTile(title: 'Pickup / Drop', subtitle: 'Student RFID boarding logs', icon: Icons.nfc_rounded, color: brandColor, onTap: () => onOpenModule(4)),
      ],
    );
  }
}
