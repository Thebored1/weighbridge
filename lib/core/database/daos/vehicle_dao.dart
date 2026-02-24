import 'package:drift/drift.dart';
import '../database.dart';

part 'vehicle_dao.g.dart';

@DriftAccessor(tables: [Vehicles, VehicleTypes, Drivers])
class VehicleDao extends DatabaseAccessor<AppDatabase> with _$VehicleDaoMixin {
  VehicleDao(AppDatabase db) : super(db);

  // Create a new vehicle
  Future<int> createVehicle(VehiclesCompanion vehicle) {
    return into(vehicles).insert(vehicle);
  }

  // Update a vehicle
  Future<bool> updateVehicle(Insertable<Vehicle> vehicle) {
    return update(vehicles).replace(vehicle);
  }

  // Get vehicle by ID
  Future<Vehicle?> getVehicleById(int id) {
    return (select(vehicles)..where((v) => v.id.equals(id))).getSingleOrNull();
  }

  // Get vehicle by registration number
  Future<Vehicle?> getVehicleByRegistrationNumber(String registrationNumber) {
    return (select(vehicles)
          ..where((v) => v.registrationNumber.equals(registrationNumber)))
        .getSingleOrNull();
  }

  // Get all active vehicles
  Future<List<Vehicle>> getActiveVehicles() {
    return (select(vehicles)
          ..where((v) => v.isActive.equals(true))
          ..orderBy([(v) => OrderingTerm.asc(v.registrationNumber)]))
        .get();
  }

  // Get all vehicles
  Future<List<Vehicle>> getAllVehicles() {
    return (select(
      vehicles,
    )..orderBy([(v) => OrderingTerm.asc(v.registrationNumber)])).get();
  }

  // Watch all vehicles
  Stream<List<Vehicle>> watchAllVehicles() {
    return (select(
      vehicles,
    )..orderBy([(v) => OrderingTerm.asc(v.registrationNumber)])).watch();
  }

  // Search vehicles by registration number
  Future<List<Vehicle>> searchVehicles(String query) {
    return (select(vehicles)
          ..where(
            (v) =>
                v.registrationNumber.like('%$query%') |
                v.ownerCompanyName.like('%$query%'),
          )
          ..orderBy([(v) => OrderingTerm.asc(v.registrationNumber)]))
        .get();
  }

  // Get vehicles by type
  Future<List<Vehicle>> getVehiclesByType(int vehicleTypeId) {
    return (select(vehicles)
          ..where((v) => v.vehicleTypeId.equals(vehicleTypeId))
          ..orderBy([(v) => OrderingTerm.asc(v.registrationNumber)]))
        .get();
  }

  // Delete vehicle
  Future<int> deleteVehicle(int id) {
    return (delete(vehicles)..where((v) => v.id.equals(id))).go();
  }

  // Deactivate vehicle
  Future<bool> deactivateVehicle(int id) async {
    final vehicle = await getVehicleById(id);
    if (vehicle == null) return false;

    return update(
      vehicles,
    ).replace(vehicle.copyWith(isActive: false, updatedAt: DateTime.now()));
  }

  // Activate vehicle
  Future<bool> activateVehicle(int id) async {
    final vehicle = await getVehicleById(id);
    if (vehicle == null) return false;

    return update(
      vehicles,
    ).replace(vehicle.copyWith(isActive: true, updatedAt: DateTime.now()));
  }
}
