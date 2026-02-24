import 'package:drift/drift.dart';
import '../database.dart';

part 'weighbridge_dao.g.dart';

@DriftAccessor(tables: [Weighbridges])
class WeighbridgeDao extends DatabaseAccessor<AppDatabase>
    with _$WeighbridgeDaoMixin {
  WeighbridgeDao(AppDatabase db) : super(db);

  // Create
  Future<int> createWeighbridge(WeighbridgesCompanion weighbridge) {
    return into(weighbridges).insert(weighbridge);
  }

  // Update
  Future<bool> updateWeighbridge(Insertable<Weighbridge> weighbridge) {
    return update(weighbridges).replace(weighbridge);
  }

  // Delete
  Future<int> deleteWeighbridge(int id) {
    return (delete(weighbridges)..where((w) => w.id.equals(id))).go();
  }

  // Get All
  Future<List<Weighbridge>> getAllWeighbridges() {
    return (select(
      weighbridges,
    )..orderBy([(w) => OrderingTerm.asc(w.weighbridgeName)])).get();
  }

  // Watch All
  Stream<List<Weighbridge>> watchAllWeighbridges() {
    return (select(
      weighbridges,
    )..orderBy([(w) => OrderingTerm.asc(w.weighbridgeName)])).watch();
  }
}
