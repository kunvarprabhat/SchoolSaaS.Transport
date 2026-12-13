import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_saas_transport/core/school_core/school_core.dart';
import 'dashboard_screen.dart';

class AppHomeScreen extends StatefulWidget {
  final Color brandColor;

  const AppHomeScreen({super.key, required this.brandColor});

  @override
  State<AppHomeScreen> createState() => _AppHomeScreenState();
}

class _AppHomeScreenState extends State<AppHomeScreen> {
  static const List<CrudModuleConfig> _modules = [
    CrudModuleConfig(
      title: 'Vehicles',
      endpoint: ApiEndpoints.transportVehicles,
      icon: Icons.directions_bus_filled_rounded,
      primaryField: 'vehicleNumber',
      secondaryFields: ['model', 'capacity', 'status'],
      idField: 'vehicleId',
      createEndpoint: '/api/Transport/CreateVehicle',
      updateEndpoint: '/api/Transport/UpdateVehicle',
      deleteEndpoint: '/api/Transport/DeleteVehicle',
      formFields: [
        CrudFieldSpec(key: 'vehicleNumber', label: 'Vehicle Number'),
        CrudFieldSpec(key: 'model', label: 'Model', required: false),
        CrudFieldSpec(key: 'capacity', label: 'Seating Capacity', type: CrudFieldType.number),
      ],
    ),
    CrudModuleConfig(
      title: 'Drivers',
      endpoint: ApiEndpoints.transportDrivers,
      icon: Icons.badge_rounded,
      primaryField: 'driverName',
      secondaryFields: ['licenseNumber', 'phone', 'status'],
      idField: 'driverId',
      createEndpoint: '/api/DriverTelemetry/CreateDriver',
      updateEndpoint: '/api/DriverTelemetry/UpdateDriver',
      deleteEndpoint: '/api/DriverTelemetry/DeleteDriver',
      formFields: [
        CrudFieldSpec(key: 'driverName', label: 'Driver Name'),
        CrudFieldSpec(key: 'licenseNumber', label: 'License Number'),
        CrudFieldSpec(key: 'phone', label: 'Phone Number', type: CrudFieldType.phone),
      ],
    ),
    CrudModuleConfig(
      title: 'Routes',
      endpoint: ApiEndpoints.transportRoutes,
      icon: Icons.alt_route_rounded,
      primaryField: 'routeName',
      secondaryFields: ['startPoint', 'endPoint', 'status'],
      idField: 'routeId',
      createEndpoint: '/api/Transport/CreateRoute',
      updateEndpoint: '/api/Transport/UpdateRoute',
      deleteEndpoint: '/api/Transport/DeleteRoute',
      formFields: [
        CrudFieldSpec(key: 'routeName', label: 'Route Name'),
        CrudFieldSpec(key: 'startPoint', label: 'Start Point'),
        CrudFieldSpec(key: 'endPoint', label: 'End Point'),
      ],
    ),
    CrudModuleConfig(
      title: 'GPS Tracking',
      endpoint: ApiEndpoints.gpsTelemetry,
      icon: Icons.gps_fixed_rounded,
      primaryField: 'vehicleNumber',
      secondaryFields: ['latitude', 'longitude', 'speed'],
      createEndpoint: ApiEndpoints.pushTelemetry,
      formFields: [
        CrudFieldSpec(key: 'vehicleId', label: 'Vehicle ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'latitude', label: 'Latitude', type: CrudFieldType.number),
        CrudFieldSpec(key: 'longitude', label: 'Longitude', type: CrudFieldType.number),
        CrudFieldSpec(key: 'speed', label: 'Speed (km/h)', type: CrudFieldType.number, required: false),
      ],
    ),
    CrudModuleConfig(
      title: 'Pickup / Drop',
      endpoint: ApiEndpoints.rfidBoarding,
      icon: Icons.nfc_rounded,
      primaryField: 'studentName',
      secondaryFields: ['stopName', 'eventTime', 'eventType'],
    ),
  ];

  void _openModule(int index) {
    final mod = _modules[index];
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(mod.title)),
          body: ApiListView.fromConfig(mod, color: widget.brandColor),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brandColor = widget.brandColor;
    return RoleShell(
      title: 'SchoolSaaS Transport',
      brandColor: brandColor,
      onLogout: () => context.go('/login'),
      tabs: [
        RoleShellTab(
          label: 'Home',
          icon: Icons.dashboard_rounded,
          page: AppDashboardScreen(brandColor: brandColor, onOpenModule: _openModule),
        ),
        ..._modules.take(3).map(
              (m) => RoleShellTab(
                label: m.title,
                icon: m.icon,
                page: ApiListView.fromConfig(m, color: brandColor),
              ),
            ),
      ],
    );
  }
}
