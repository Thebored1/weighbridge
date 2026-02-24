import 'package:drift/drift.dart';
import '../database.dart';

part 'location_dao.g.dart';

@DriftAccessor(tables: [Locations])
class LocationDao extends DatabaseAccessor<AppDatabase>
    with _$LocationDaoMixin {
  LocationDao(AppDatabase db) : super(db);

  // Create a new location
  Future<int> createLocation(LocationsCompanion location) {
    return into(locations).insert(location);
  }

  // Update a location
  Future<bool> updateLocation(Insertable<Location> location) {
    return update(locations).replace(location);
  }

  // Get location by ID
  Future<Location?> getLocationById(int id) {
    return (select(locations)..where((l) => l.id.equals(id))).getSingleOrNull();
  }

  // Get location by branch code
  Future<Location?> getLocationByBranchCode(String branchCode) {
    return (select(
      locations,
    )..where((l) => l.branchCode.equals(branchCode))).getSingleOrNull();
  }

  // Get all active locations
  Future<List<Location>> getActiveLocations() {
    return (select(locations)
          ..where((l) => l.isActive.equals(true))
          ..orderBy([(l) => OrderingTerm.asc(l.branchName)]))
        .get();
  }

  // Get all locations
  Future<List<Location>> getAllLocations() {
    return (select(
      locations,
    )..orderBy([(l) => OrderingTerm.asc(l.branchName)])).get();
  }

  // Watch all locations
  Stream<List<Location>> watchAllLocations() {
    return (select(
      locations,
    )..orderBy([(l) => OrderingTerm.asc(l.branchName)])).watch();
  }

  // Search locations
  Future<List<Location>> searchLocations(String query) {
    return (select(locations)
          ..where(
            (l) =>
                l.branchCode.like('%$query%') | l.branchName.like('%$query%'),
          )
          ..orderBy([(l) => OrderingTerm.asc(l.branchName)]))
        .get();
  }

  // Delete location
  Future<int> deleteLocation(int id) {
    return (delete(locations)..where((l) => l.id.equals(id))).go();
  }

  // Deactivate location
  Future<bool> deactivateLocation(int id) async {
    final location = await getLocationById(id);
    if (location == null) return false;

    return update(
      locations,
    ).replace(location.copyWith(isActive: false, updatedAt: DateTime.now()));
  }

  // Activate location
  Future<bool> activateLocation(int id) async {
    final location = await getLocationById(id);
    if (location == null) return false;

    return update(
      locations,
    ).replace(location.copyWith(isActive: true, updatedAt: DateTime.now()));
  }
}
