import 'package:drift/drift.dart';
import '../database.dart';

part 'transporter_dao.g.dart';

@DriftAccessor(tables: [Transporters])
class TransporterDao extends DatabaseAccessor<AppDatabase>
    with _$TransporterDaoMixin {
  TransporterDao(AppDatabase db) : super(db);

  // Create a new transporter
  Future<int> createTransporter(TransportersCompanion transporter) {
    return into(transporters).insert(transporter);
  }

  // Update a transporter
  Future<bool> updateTransporter(Insertable<Transporter> transporter) {
    return update(transporters).replace(transporter);
  }

  // Get transporter by ID
  Future<Transporter?> getTransporterById(int id) {
    return (select(
      transporters,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  // Get transporter by code
  Future<Transporter?> getTransporterByCode(String transporterCode) {
    return (select(transporters)
          ..where((t) => t.transporterCode.equals(transporterCode)))
        .getSingleOrNull();
  }

  // Get all active transporters
  Future<List<Transporter>> getActiveTransporters() {
    return (select(transporters)
          ..where((t) => t.isActive.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.transporterName)]))
        .get();
  }

  // Get all transporters
  Future<List<Transporter>> getAllTransporters() {
    return (select(
      transporters,
    )..orderBy([(t) => OrderingTerm.asc(t.transporterName)])).get();
  }

  // Watch all transporters
  Stream<List<Transporter>> watchAllTransporters() {
    return (select(
      transporters,
    )..orderBy([(t) => OrderingTerm.asc(t.transporterName)])).watch();
  }

  // Search transporters
  Future<List<Transporter>> searchTransporters(String query) {
    return (select(transporters)
          ..where(
            (t) =>
                t.transporterCode.like('%$query%') |
                t.transporterName.like('%$query%'),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.transporterName)]))
        .get();
  }

  // Delete transporter
  Future<int> deleteTransporter(int id) {
    return (delete(transporters)..where((t) => t.id.equals(id))).go();
  }

  // Deactivate transporter
  Future<bool> deactivateTransporter(int id) async {
    final transporter = await getTransporterById(id);
    if (transporter == null) return false;

    return update(
      transporters,
    ).replace(transporter.copyWith(isActive: false, updatedAt: DateTime.now()));
  }

  // Activate transporter
  Future<bool> activateTransporter(int id) async {
    final transporter = await getTransporterById(id);
    if (transporter == null) return false;

    return update(
      transporters,
    ).replace(transporter.copyWith(isActive: true, updatedAt: DateTime.now()));
  }
}
