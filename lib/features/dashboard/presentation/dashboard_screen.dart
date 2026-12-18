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
        ModuleTile(title: 'RFID Boarding', subtitle: 'Student RFID boarding & scan logs', icon: Icons.nfc_rounded, color: brandColor, onTap: () => onOpenModule(4)),
        ModuleTile(title: 'Stops', subtitle: 'Bus stops & coordinates', icon: Icons.location_on_rounded, color: brandColor, onTap: () => onOpenModule(5)),
        ModuleTile(title: 'Conductors', subtitle: 'Conductor roster & verification', icon: Icons.support_agent_rounded, color: brandColor, onTap: () => onOpenModule(6)),
        ModuleTile(title: 'Assignments', subtitle: 'Route, vehicle & crew mapping', icon: Icons.assignment_ind_rounded, color: brandColor, onTap: () => onOpenModule(7)),
        ModuleTile(title: 'Allocations', subtitle: 'Student & staff bus seat allocation', icon: Icons.airline_seat_recline_normal_rounded, color: brandColor, onTap: () => onOpenModule(8)),
        ModuleTile(title: 'Trips', subtitle: 'Daily trip schedule & status', icon: Icons.route_rounded, color: brandColor, onTap: () => onOpenModule(9)),
        ModuleTile(title: 'Fuel Logs', subtitle: 'Fuel entries & mileage tracking', icon: Icons.local_gas_station_rounded, color: brandColor, onTap: () => onOpenModule(10)),
        ModuleTile(title: 'Maintenance', subtitle: 'Vehicle servicing & repairs', icon: Icons.build_rounded, color: brandColor, onTap: () => onOpenModule(11)),
        ModuleTile(title: 'Incidents', subtitle: 'Accident & insurance claims', icon: Icons.report_problem_rounded, color: brandColor, onTap: () => onOpenModule(12)),
        ModuleTile(title: 'Inventory', subtitle: 'GPS kits, cameras & spare parts', icon: Icons.inventory_2_rounded, color: brandColor, onTap: () => onOpenModule(13)),
        ModuleTile(title: 'Gate Logs', subtitle: 'Campus entry & exit register', icon: Icons.sensor_door_rounded, color: brandColor, onTap: () => onOpenModule(14)),
        ModuleTile(title: 'Compliance Alerts', subtitle: 'Insurance, fitness & permit alerts', icon: Icons.verified_user_rounded, color: brandColor, onTap: () => onOpenModule(15)),
      ],
    );
  }
}
