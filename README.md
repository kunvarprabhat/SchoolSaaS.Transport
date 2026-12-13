# SchoolSaaS Transport

Vehicles, drivers, routes, live GPS & pickup/drop logs

- **Package**: `school_saas_transport`
- **Allowed Roles**: `transportManager, driver, schoolAdmin`
- **Shared Core**: `../packages/school_core`
- **Backend API**: `SchoolWeb_Api` (configured via `.env` → `API_BASE_URL`)

## Included Modules
- **Vehicles** — Vehicle management (`ApiEndpoints.transportVehicles`)
- **Drivers** — Driver management (`ApiEndpoints.transportDrivers`)
- **Routes** — Route & stop management (`ApiEndpoints.transportRoutes`)
- **GPS Tracking** — Live telemetry status (`ApiEndpoints.gpsTelemetry`)
- **Pickup / Drop** — Student RFID boarding logs (`ApiEndpoints.rfidBoarding`)

## Run Commands
```bash
flutter create --platforms=android,ios .
flutter pub get
flutter run
```
