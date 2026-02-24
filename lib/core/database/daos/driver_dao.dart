import 'package:drift/drift.dart';
import '../database.dart';

part 'driver_dao.g.dart';

@DriftAccessor(tables: [Drivers])
class DriverDao extends DatabaseAccessor<AppDatabase> with _$DriverDaoMixin {
  DriverDao(AppDatabase db) : super(db);

  // Create a new driver
  Future<int> createDriver(DriversCompanion driver) {
    return into(drivers).insert(driver);
  }

  // Update a driver
  Future<bool> updateDriver(Insertable<Driver> driver) {
    return update(drivers).replace(driver);
  }

  // Get driver by ID
  Future<Driver?> getDriverById(int id) {
    return (select(drivers)..where((d) => d.id.equals(id))).getSingleOrNull();
  }

  // Get driver by driver ID
  Future<Driver?> getDriverByDriverId(String driverId) {
    return (select(
      drivers,
    )..where((d) => d.driverId.equals(driverId))).getSingleOrNull();
  }

  // Get driver by license number
  Future<Driver?> getDriverByLicenseNumber(String licenseNumber) {
    return (select(
      drivers,
    )..where((d) => d.licenseNumber.equals(licenseNumber))).getSingleOrNull();
  }

  // Get all active drivers
  Future<List<Driver>> getActiveDrivers() {
    return (select(drivers)
          ..where((d) => d.isActive.equals(true))
          ..orderBy([(d) => OrderingTerm.asc(d.driverName)]))
        .get();
  }

  // Get all drivers
  Future<List<Driver>> getAllDrivers() {
    return (select(
      drivers,
    )..orderBy([(d) => OrderingTerm.asc(d.driverName)])).get();
  }

  // Watch all drivers
  Stream<List<Driver>> watchAllDrivers() {
    return (select(
      drivers,
    )..orderBy([(d) => OrderingTerm.asc(d.driverName)])).watch();
  }

  // Search drivers
  Future<List<Driver>> searchDrivers(String query) {
    return (select(drivers)
          ..where(
            (d) =>
                d.driverId.like('%$query%') |
                d.driverName.like('%$query%') |
                d.licenseNumber.like('%$query%'),
          )
          ..orderBy([(d) => OrderingTerm.asc(d.driverName)]))
        .get();
  }

  // Delete driver
  Future<int> deleteDriver(int id) {
    return (delete(drivers)..where((d) => d.id.equals(id))).go();
  }

  // Deactivate driver
  Future<bool> deactivateDriver(int id) async {
    final driver = await getDriverById(id);
    if (driver == null) return false;

    return update(
      drivers,
    ).replace(driver.copyWith(isActive: false, updatedAt: DateTime.now()));
  }

  // Activate driver
  Future<bool> activateDriver(int id) async {
    final driver = await getDriverById(id);
    if (driver == null) return false;

    return update(
      drivers,
    ).replace(driver.copyWith(isActive: true, updatedAt: DateTime.now()));
  }
}
