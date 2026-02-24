import 'package:drift/drift.dart';
import '../database.dart';

part 'material_dao.g.dart';

@DriftAccessor(tables: [Materials])
class MaterialDao extends DatabaseAccessor<AppDatabase>
    with _$MaterialDaoMixin {
  MaterialDao(AppDatabase db) : super(db);

  // Create a new material
  Future<int> createMaterial(MaterialsCompanion material) {
    return into(materials).insert(material);
  }

  // Update a material
  Future<bool> updateMaterial(Insertable<Material> material) {
    return update(materials).replace(material);
  }

  // Get material by ID
  Future<Material?> getMaterialById(int id) {
    return (select(materials)..where((m) => m.id.equals(id))).getSingleOrNull();
  }

  // Get material by code
  Future<Material?> getMaterialByCode(String materialCode) {
    return (select(
      materials,
    )..where((m) => m.materialCode.equals(materialCode))).getSingleOrNull();
  }

  // Get all active materials
  Future<List<Material>> getActiveMaterials() {
    return (select(materials)
          ..where((m) => m.isActive.equals(true))
          ..orderBy([(m) => OrderingTerm.asc(m.materialName)]))
        .get();
  }

  // Get all materials
  Future<List<Material>> getAllMaterials() {
    return (select(
      materials,
    )..orderBy([(m) => OrderingTerm.asc(m.materialName)])).get();
  }

  // Watch all materials
  Stream<List<Material>> watchAllMaterials() {
    return (select(
      materials,
    )..orderBy([(m) => OrderingTerm.asc(m.materialName)])).watch();
  }

  // Search materials
  Future<List<Material>> searchMaterials(String query) {
    return (select(materials)
          ..where(
            (m) =>
                m.materialCode.like('%$query%') |
                m.materialName.like('%$query%'),
          )
          ..orderBy([(m) => OrderingTerm.asc(m.materialName)]))
        .get();
  }

  // Get materials by category
  Future<List<Material>> getMaterialsByCategory(String category) {
    return (select(materials)
          ..where((m) => m.category.equals(category))
          ..orderBy([(m) => OrderingTerm.asc(m.materialName)]))
        .get();
  }

  // Delete material
  Future<int> deleteMaterial(int id) {
    return (delete(materials)..where((m) => m.id.equals(id))).go();
  }

  // Deactivate material
  Future<bool> deactivateMaterial(int id) async {
    final material = await getMaterialById(id);
    if (material == null) return false;

    return update(
      materials,
    ).replace(material.copyWith(isActive: false, updatedAt: DateTime.now()));
  }

  // Activate material
  Future<bool> activateMaterial(int id) async {
    final material = await getMaterialById(id);
    if (material == null) return false;

    return update(
      materials,
    ).replace(material.copyWith(isActive: true, updatedAt: DateTime.now()));
  }
}
