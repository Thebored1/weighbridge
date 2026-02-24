import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

// Import DAOs
import 'daos/transaction_dao.dart';
import 'daos/vehicle_dao.dart';
import 'daos/material_dao.dart';
import 'daos/customer_dao.dart';
import 'daos/supplier_dao.dart';
import 'daos/user_dao.dart';
import 'daos/driver_dao.dart';
import 'daos/location_dao.dart';
import 'daos/vehicle_type_dao.dart';
import 'daos/transporter_dao.dart';
import 'daos/settings_dao.dart';
import 'daos/weighbridge_dao.dart';

part 'database.g.dart';

// ==================== MASTER TABLES ====================

// Vehicle Types Table
class VehicleTypes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get typeCode => text().withLength(min: 1, max: 50).unique()();
  TextColumn get typeName => text().withLength(min: 1, max: 100)();
  RealColumn get averageTareWeight => real().nullable()();
  TextColumn get description => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Drivers Table
class Drivers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get driverId => text().withLength(min: 1, max: 50).unique()();
  TextColumn get driverName => text().withLength(min: 1, max: 100)();
  TextColumn get licenseNumber => text().withLength(min: 1, max: 50)();
  TextColumn get contactNumber => text().withLength(min: 1, max: 20)();
  TextColumn get address => text().nullable()();
  TextColumn get associatedCompany => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Vehicles Table
class Vehicles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get registrationNumber =>
      text().withLength(min: 1, max: 50).unique()();
  IntColumn get vehicleTypeId =>
      integer().nullable().references(VehicleTypes, #id)();
  TextColumn get ownerCompanyName => text().nullable()();
  IntColumn get driverId => integer().nullable().references(Drivers, #id)();
  TextColumn get driverName => text().nullable()();
  TextColumn get driverContactNumber => text().nullable()();
  RealColumn get tareWeight => real().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Materials Table
class Materials extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get materialCode => text().withLength(min: 1, max: 50).unique()();
  TextColumn get materialName => text().withLength(min: 1, max: 100)();
  TextColumn get category =>
      text().nullable()(); // Raw Material, Finished Goods, Scrap, Waste
  TextColumn get hsnSacCode => text().nullable()();
  RealColumn get ratePerUnit => real().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Customers Table
class Customers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get customerCode => text().withLength(min: 1, max: 50).unique()();
  TextColumn get customerName => text().withLength(min: 1, max: 100)();
  TextColumn get contactPerson => text().nullable()();
  TextColumn get phoneNumber => text().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get cityState => text().nullable()();
  TextColumn get gstNumber => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Suppliers Table
class Suppliers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get supplierCode => text().withLength(min: 1, max: 50).unique()();
  TextColumn get supplierName => text().withLength(min: 1, max: 100)();
  TextColumn get contactPerson => text().nullable()();
  TextColumn get phoneNumber => text().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get cityState => text().nullable()();
  TextColumn get gstNumber => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Locations Table
class Locations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get branchCode => text().withLength(min: 1, max: 50).unique()();
  TextColumn get branchName => text().withLength(min: 1, max: 100)();
  TextColumn get address => text().nullable()();
  RealColumn get weighbridgeCapacity => real().nullable()();
  TextColumn get contactPerson => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Transporters Table
class Transporters extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get transporterCode =>
      text().withLength(min: 1, max: 50).unique()();
  TextColumn get transporterName => text().withLength(min: 1, max: 100)();
  TextColumn get contactPerson => text().nullable()();
  TextColumn get phoneEmail => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get gstNumber => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Users Table
class Users extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get username => text().withLength(min: 1, max: 50).unique()();
  TextColumn get password => text()(); // Should be hashed in production
  TextColumn get fullName => text().withLength(min: 1, max: 100)();
  TextColumn get role => text()(); // Admin, Supervisor, Operator, Viewer
  TextColumn get email => text().nullable()();
  TextColumn get phoneNumber => text().nullable()();
  TextColumn get assignedBranch => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Company Settings Table (Singleton)
class CompanySettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get companyName => text().withLength(min: 1, max: 200)();
  TextColumn get address => text().nullable()();
  TextColumn get phoneEmail => text().nullable()();
  TextColumn get gstNumber => text().nullable()();
  RealColumn get weighbridgeCapacity => real().nullable()();
  TextColumn get ticketPrefixFormat => text().nullable()();
  TextColumn get financialYearStart => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Ticket Configuration Table
class TicketConfigurations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get headerText => text().nullable()();
  TextColumn get footerText => text().nullable()();
  IntColumn get numberOfCopies => integer().withDefault(const Constant(1))();
  BoolColumn get barcodeQrEnabled =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Weighbridges Table
class Weighbridges extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get weighbridgeId => text().withLength(min: 1, max: 50).unique()();
  TextColumn get weighbridgeName => text().withLength(min: 1, max: 100)();
  TextColumn get location => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// ==================== TRANSACTION TABLES ====================

// Weighbridge Transactions Table
class WeighbridgeTransactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get ticketNumber => text().withLength(min: 1, max: 50).unique()();
  DateTimeColumn get ticketDate => dateTime().withDefault(currentDateAndTime)();

  // Vehicle and Driver Info
  IntColumn get vehicleId => integer().nullable().references(Vehicles, #id)();
  TextColumn get vehicleNumber => text().nullable()();
  TextColumn get driverName => text().nullable()();

  // Weighbridge Info
  TextColumn get weighbridgeNo => text().nullable()();

  // Party Info
  TextColumn get companyName => text().nullable()();
  TextColumn get partyName => text().nullable()();
  TextColumn get owner => text().nullable()();
  IntColumn get customerId => integer().nullable().references(Customers, #id)();
  IntColumn get supplierId => integer().nullable().references(Suppliers, #id)();
  IntColumn get transporterId =>
      integer().nullable().references(Transporters, #id)();

  // Material Info
  IntColumn get materialId => integer().nullable().references(Materials, #id)();
  TextColumn get materialName => text().nullable()();

  // Location Info
  IntColumn get loadingLocationId =>
      integer().nullable().references(Locations, #id)();
  TextColumn get loadingPlace => text().nullable()();
  IntColumn get unloadingLocationId =>
      integer().nullable().references(Locations, #id)();
  TextColumn get unloadingPlace => text().nullable()();

  // Weight Info
  RealColumn get grossWeight => real().nullable()();
  DateTimeColumn get grossWeightTime => dateTime().nullable()();
  RealColumn get tareWeight => real().nullable()();
  DateTimeColumn get tareWeightTime => dateTime().nullable()();
  RealColumn get netWeight => real().nullable()();

  // Additional Info
  TextColumn get remarks => text().nullable()();
  TextColumn get status => text().withDefault(
    const Constant('PENDING_GROSS'),
  )(); // PENDING_GROSS, PENDING_TARE, COMPLETED

  // Camera Images
  TextColumn get grossWeightImage => text().nullable()();
  TextColumn get tareWeightImage => text().nullable()();

  // User Info
  IntColumn get createdByUserId =>
      integer().nullable().references(Users, #id)();
  IntColumn get updatedByUserId =>
      integer().nullable().references(Users, #id)();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// ==================== DATABASE CLASS ====================

@DriftDatabase(
  tables: [
    VehicleTypes,
    Drivers,
    Vehicles,
    Materials,
    Customers,
    Suppliers,
    Locations,
    Transporters,
    Users,
    CompanySettings,
    TicketConfigurations,
    Weighbridges,
    WeighbridgeTransactions,
  ],
  daos: [
    TransactionDao,
    VehicleDao,
    MaterialDao,
    CustomerDao,
    SupplierDao,
    UserDao,
    DriverDao,
    LocationDao,
    VehicleTypeDao,
    TransporterDao,
    SettingsDao,
    WeighbridgeDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          // Migration from version 1 to 2: Add image columns
          await m.addColumn(
            weighbridgeTransactions,
            weighbridgeTransactions.grossWeightImage,
          );
          await m.addColumn(
            weighbridgeTransactions,
            weighbridgeTransactions.tareWeightImage,
          );
        }
      },
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationSupportDirectory();
    final file = File(p.join(dbFolder.path, 'weighbridge.db'));
    return NativeDatabase(file);
  });
}
