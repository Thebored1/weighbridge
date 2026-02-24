import 'package:drift/drift.dart';
import '../database.dart';

part 'vehicle_type_dao.g.dart';

@DriftAccessor(tables: [VehicleTypes])
class VehicleTypeDao extends DatabaseAccessor<AppDatabase>
    with _$VehicleTypeDaoMixin {
  VehicleTypeDao(AppDatabase db) : super(db);

  // Create a new vehicle type
  Future<int> createVehicleType(VehicleTypesCompanion vehicleType) {
    return into(vehicleTypes).insert(vehicleType);
  }

  // Update a vehicle type
  Future<bool> updateVehicleType(Insertable<VehicleType> vehicleType) {
    return update(vehicleTypes).replace(vehicleType);
  }

  // Get vehicle type by ID
  Future<VehicleType?> getVehicleTypeById(int id) {
    return (select(
      vehicleTypes,
    )..where((vt) => vt.id.equals(id))).getSingleOrNull();
  }

  // Get vehicle type by code
  Future<VehicleType?> getVehicleTypeByCode(String typeCode) {
    return (select(
      vehicleTypes,
    )..where((vt) => vt.typeCode.equals(typeCode))).getSingleOrNull();
  }

  // Get all vehicle types
  Future<List<VehicleType>> getAllVehicleTypes() {
    return (select(
      vehicleTypes,
    )..orderBy([(t) => OrderingTerm.asc(t.typeName)])).get();
  }

  // Watch all vehicle types
  Stream<List<VehicleType>> watchAllVehicleTypes() {
    return (select(
      vehicleTypes,
    )..orderBy([(t) => OrderingTerm.asc(t.typeName)])).watch();
  }

  // Search vehicle types
  Future<List<VehicleType>> searchVehicleTypes(String query) {
    return (select(vehicleTypes)
          ..where(
            (vt) => vt.typeCode.like('%$query%') | vt.typeName.like('%$query%'),
          )
          ..orderBy([(vt) => OrderingTerm.asc(vt.typeName)]))
        .get();
  }

  // Delete vehicle type
  Future<int> deleteVehicleType(int id) {
    return (delete(vehicleTypes)..where((vt) => vt.id.equals(id))).go();
  }
}
