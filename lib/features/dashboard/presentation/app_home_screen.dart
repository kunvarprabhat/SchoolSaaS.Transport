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
      createEndpoint: '/api/Transport/Vehicles',
      updateEndpoint: '/api/Transport/Vehicles',
      deleteEndpoint: '/api/Transport/Vehicles',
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
      createEndpoint: '/api/Transport/Routes',
      updateEndpoint: '/api/Transport/Routes',
      deleteEndpoint: '/api/Transport/Routes',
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
      title: 'RFID Boarding',
      endpoint: '/api/Transport/Rfid/Logs',
      icon: Icons.nfc_rounded,
      primaryField: 'studentName',
      secondaryFields: ['rfidTag', 'scanType', 'scanTime'],
      createEndpoint: '/api/Transport/Rfid/Scan',
      formFields: [
        CrudFieldSpec(key: 'tripId', label: 'Trip ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'rfidTag', label: 'RFID Tag'),
        CrudFieldSpec(key: 'scanType', label: 'Scan Type', type: CrudFieldType.dropdown, options: ['Boarded', 'Alighted']),
      ],
    ),
    CrudModuleConfig(
      title: 'Stops',
      endpoint: '/api/Transport/Stops',
      icon: Icons.location_on_rounded,
      primaryField: 'stopName',
      secondaryFields: ['landmark', 'distanceFromSource', 'status'],
      idField: 'id',
      createEndpoint: '/api/Transport/Stops',
      updateEndpoint: '/api/Transport/Stops',
      deleteEndpoint: '/api/Transport/Stops',
      formFields: [
        CrudFieldSpec(key: 'stopName', label: 'Stop Name'),
        CrudFieldSpec(key: 'landmark', label: 'Landmark', required: false),
        CrudFieldSpec(key: 'latitude', label: 'Latitude', type: CrudFieldType.number),
        CrudFieldSpec(key: 'longitude', label: 'Longitude', type: CrudFieldType.number),
        CrudFieldSpec(key: 'distanceFromSource', label: 'Distance (km)', type: CrudFieldType.number),
      ],
    ),
    CrudModuleConfig(
      title: 'Conductors',
      endpoint: '/api/Transport/Conductors',
      icon: Icons.support_agent_rounded,
      primaryField: 'employeeName',
      secondaryFields: ['licenseNumber', 'contactNumber', 'status'],
      idField: 'id',
      createEndpoint: '/api/Transport/Conductors',
      updateEndpoint: '/api/Transport/Conductors',
      deleteEndpoint: '/api/Transport/Conductors',
      formFields: [
        CrudFieldSpec(key: 'employeeId', label: 'Employee ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'licenseNumber', label: 'License Number'),
        CrudFieldSpec(key: 'contactNumber', label: 'Contact Number', type: CrudFieldType.phone),
        CrudFieldSpec(key: 'emergencyContact', label: 'Emergency Contact', type: CrudFieldType.phone, required: false),
      ],
    ),
    CrudModuleConfig(
      title: 'Assignments',
      endpoint: '/api/Transport/Assignments',
      icon: Icons.assignment_ind_rounded,
      primaryField: 'routeName',
      secondaryFields: ['vehicleNumber', 'driverName', 'status'],
      idField: 'id',
      createEndpoint: '/api/Transport/Assignments',
      updateEndpoint: '/api/Transport/Assignments',
      deleteEndpoint: '/api/Transport/Assignments',
      formFields: [
        CrudFieldSpec(key: 'routeId', label: 'Route ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'vehicleId', label: 'Vehicle ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'driverId', label: 'Driver ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'conductorId', label: 'Conductor ID', type: CrudFieldType.number, required: false),
        CrudFieldSpec(key: 'academicYearId', label: 'Academic Year ID', type: CrudFieldType.number),
      ],
    ),
    CrudModuleConfig(
      title: 'Allocations',
      endpoint: '/api/Transport/Allocations',
      icon: Icons.airline_seat_recline_normal_rounded,
      primaryField: 'studentName',
      secondaryFields: ['routeName', 'seatNumber', 'status'],
      idField: 'id',
      createEndpoint: '/api/Transport/Allocations',
      deleteEndpoint: '/api/Transport/Allocations',
      formFields: [
        CrudFieldSpec(key: 'studentId', label: 'Student ID', type: CrudFieldType.number, required: false),
        CrudFieldSpec(key: 'employeeId', label: 'Employee ID', type: CrudFieldType.number, required: false),
        CrudFieldSpec(key: 'transportRouteId', label: 'Route ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'pickupStopId', label: 'Pickup Stop ID', type: CrudFieldType.number, required: false),
        CrudFieldSpec(key: 'dropStopId', label: 'Drop Stop ID', type: CrudFieldType.number, required: false),
        CrudFieldSpec(key: 'seatNumber', label: 'Seat Number', required: false),
      ],
    ),
    CrudModuleConfig(
      title: 'Trips',
      endpoint: '/api/Transport/Trips',
      icon: Icons.route_rounded,
      primaryField: 'routeName',
      secondaryFields: ['vehicleNumber', 'tripDate', 'status'],
      idField: 'id',
      createEndpoint: '/api/Transport/Trips',
      formFields: [
        CrudFieldSpec(key: 'routeId', label: 'Route ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'vehicleId', label: 'Vehicle ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'driverId', label: 'Driver ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'tripDate', label: 'Trip Date (YYYY-MM-DD)', type: CrudFieldType.date),
        CrudFieldSpec(key: 'status', label: 'Status', type: CrudFieldType.dropdown, options: ['Scheduled', 'InProgress', 'Completed', 'Cancelled']),
      ],
    ),
    CrudModuleConfig(
      title: 'Fuel Logs',
      endpoint: '/api/Transport/Fuel/Logs',
      icon: Icons.local_gas_station_rounded,
      primaryField: 'vehicleName',
      secondaryFields: ['vendorName', 'fuelQuantity', 'totalCost'],
      createEndpoint: '/api/Transport/Fuel/Log',
      formFields: [
        CrudFieldSpec(key: 'vehicleId', label: 'Vehicle ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'purchaseDate', label: 'Purchase Date (YYYY-MM-DD)', type: CrudFieldType.date),
        CrudFieldSpec(key: 'vendorName', label: 'Vendor Name'),
        CrudFieldSpec(key: 'fuelQuantity', label: 'Quantity (Liters)', type: CrudFieldType.number),
        CrudFieldSpec(key: 'costPerUnit', label: 'Cost / Liter', type: CrudFieldType.number),
        CrudFieldSpec(key: 'totalCost', label: 'Total Cost', type: CrudFieldType.number),
        CrudFieldSpec(key: 'odometerReading', label: 'Odometer Reading', type: CrudFieldType.number),
      ],
    ),
    CrudModuleConfig(
      title: 'Maintenance',
      endpoint: '/api/Transport/Maintenance/Logs',
      icon: Icons.build_rounded,
      primaryField: 'vehicleName',
      secondaryFields: ['maintenanceType', 'serviceDate', 'cost'],
      createEndpoint: '/api/Transport/Maintenance',
      formFields: [
        CrudFieldSpec(key: 'vehicleId', label: 'Vehicle ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'maintenanceType', label: 'Maintenance Type'),
        CrudFieldSpec(key: 'serviceDate', label: 'Service Date (YYYY-MM-DD)', type: CrudFieldType.date),
        CrudFieldSpec(key: 'odometer', label: 'Odometer', type: CrudFieldType.number),
        CrudFieldSpec(key: 'cost', label: 'Cost', type: CrudFieldType.number),
        CrudFieldSpec(key: 'vendorName', label: 'Vendor Name', required: false),
        CrudFieldSpec(key: 'details', label: 'Details', type: CrudFieldType.multiline, required: false),
      ],
    ),
    CrudModuleConfig(
      title: 'Incidents',
      endpoint: '/api/Transport/Incidents',
      icon: Icons.report_problem_rounded,
      primaryField: 'description',
      secondaryFields: ['incidentDate', 'claimNumber', 'repairCost'],
      createEndpoint: '/api/Transport/Incidents',
      formFields: [
        CrudFieldSpec(key: 'vehicleId', label: 'Vehicle ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'incidentDate', label: 'Incident Date (YYYY-MM-DD)', type: CrudFieldType.date),
        CrudFieldSpec(key: 'description', label: 'Description', type: CrudFieldType.multiline),
        CrudFieldSpec(key: 'claimNumber', label: 'Claim Number', required: false),
        CrudFieldSpec(key: 'claimAmount', label: 'Claim Amount', type: CrudFieldType.number, required: false),
        CrudFieldSpec(key: 'repairCost', label: 'Repair Cost', type: CrudFieldType.number, required: false),
      ],
    ),
    CrudModuleConfig(
      title: 'Inventory',
      endpoint: '/api/Transport/Inventory',
      icon: Icons.inventory_2_rounded,
      primaryField: 'itemName',
      secondaryFields: ['category', 'serialNumber', 'status'],
      createEndpoint: '/api/Transport/Inventory',
      formFields: [
        CrudFieldSpec(key: 'itemName', label: 'Item Name'),
        CrudFieldSpec(key: 'category', label: 'Category'),
        CrudFieldSpec(key: 'serialNumber', label: 'Serial Number', required: false),
        CrudFieldSpec(key: 'status', label: 'Status', type: CrudFieldType.dropdown, options: ['Active', 'InUse', 'Damaged', 'Retired']),
      ],
    ),
    CrudModuleConfig(
      title: 'Gate Logs',
      endpoint: '/api/Transport/GateLogs',
      icon: Icons.sensor_door_rounded,
      primaryField: 'vehicleNumber',
      secondaryFields: ['driverName', 'purpose', 'status'],
      createEndpoint: '/api/Transport/GateLogs/Entry',
      formFields: [
        CrudFieldSpec(key: 'vehicleNumber', label: 'Vehicle Number'),
        CrudFieldSpec(key: 'driverName', label: 'Driver Name'),
        CrudFieldSpec(key: 'purpose', label: 'Purpose'),
        CrudFieldSpec(key: 'entryTime', label: 'Entry Time (YYYY-MM-DD)', type: CrudFieldType.date),
        CrudFieldSpec(key: 'status', label: 'Status', type: CrudFieldType.dropdown, options: ['Inside', 'Exited']),
      ],
    ),
    CrudModuleConfig(
      title: 'Compliance Alerts',
      endpoint: '/api/Transport/Vehicles/Compliance-Alerts',
      icon: Icons.verified_user_rounded,
      primaryField: 'vehicleNumber',
      secondaryFields: ['alertType', 'expiryDate', 'status'],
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
