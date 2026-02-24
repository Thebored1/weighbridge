# Weighbridge Database

Drift-based SQLite database for the weighbridge management system.

## Structure

```
database/
├── database.dart              # Main database configuration with all tables
├── database_provider.dart     # Singleton provider for database access
├── daos/                      # Data Access Objects
│   ├── transaction_dao.dart   # Weighbridge transactions
│   ├── vehicle_dao.dart       # Vehicle management
│   ├── material_dao.dart      # Material management
│   ├── customer_dao.dart      # Customer management
│   ├── supplier_dao.dart      # Supplier management
│   ├── user_dao.dart          # User authentication
│   ├── driver_dao.dart        # Driver management
│   ├── location_dao.dart      # Location/branch management
│   ├── vehicle_type_dao.dart  # Vehicle types
│   ├── uom_dao.dart           # Units of measurement
│   ├── transporter_dao.dart   # Transporter management
│   └── settings_dao.dart      # Company & ticket settings
└── examples/
    └── database_examples.dart # Usage examples
```

## Quick Start

```dart
import 'package:weighbridge/core/database/database_provider.dart';

// Get database instance
final db = DatabaseProvider().database;

// Use DAOs
final vehicles = await db.vehicleDao.getActiveVehicles();
final transactions = await db.transactionDao.getPendingGrossTransactions();
```

## Tables

- **Master Data**: VehicleTypes, Drivers, Vehicles, UOMs, Materials, Customers, Suppliers, Locations, Transporters, Users, CompanySettings, TicketConfigurations
- **Transactions**: WeighbridgeTransactions

## Code Generation

After modifying tables or DAOs, run:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Documentation

See [examples/database_examples.dart](examples/database_examples.dart) for comprehensive usage examples.
