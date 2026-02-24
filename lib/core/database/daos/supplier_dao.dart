import 'package:drift/drift.dart';
import '../database.dart';

part 'supplier_dao.g.dart';

@DriftAccessor(tables: [Suppliers])
class SupplierDao extends DatabaseAccessor<AppDatabase>
    with _$SupplierDaoMixin {
  SupplierDao(AppDatabase db) : super(db);

  // Create a new supplier
  Future<int> createSupplier(SuppliersCompanion supplier) {
    return into(suppliers).insert(supplier);
  }

  // Update a supplier
  Future<bool> updateSupplier(Insertable<Supplier> supplier) {
    return update(suppliers).replace(supplier);
  }

  // Get supplier by ID
  Future<Supplier?> getSupplierById(int id) {
    return (select(suppliers)..where((s) => s.id.equals(id))).getSingleOrNull();
  }

  // Get supplier by code
  Future<Supplier?> getSupplierByCode(String supplierCode) {
    return (select(
      suppliers,
    )..where((s) => s.supplierCode.equals(supplierCode))).getSingleOrNull();
  }

  // Get all active suppliers
  Future<List<Supplier>> getActiveSuppliers() {
    return (select(suppliers)
          ..where((s) => s.isActive.equals(true))
          ..orderBy([(s) => OrderingTerm.asc(s.supplierName)]))
        .get();
  }

  // Get all suppliers
  Future<List<Supplier>> getAllSuppliers() {
    return (select(
      suppliers,
    )..orderBy([(s) => OrderingTerm.asc(s.supplierName)])).get();
  }

  // Watch all suppliers
  Stream<List<Supplier>> watchAllSuppliers() {
    return (select(
      suppliers,
    )..orderBy([(s) => OrderingTerm.asc(s.supplierName)])).watch();
  }

  // Search suppliers
  Future<List<Supplier>> searchSuppliers(String query) {
    return (select(suppliers)
          ..where(
            (s) =>
                s.supplierCode.like('%$query%') |
                s.supplierName.like('%$query%') |
                s.contactPerson.like('%$query%'),
          )
          ..orderBy([(s) => OrderingTerm.asc(s.supplierName)]))
        .get();
  }

  // Delete supplier
  Future<int> deleteSupplier(int id) {
    return (delete(suppliers)..where((s) => s.id.equals(id))).go();
  }

  // Deactivate supplier
  Future<bool> deactivateSupplier(int id) async {
    final supplier = await getSupplierById(id);
    if (supplier == null) return false;

    return update(
      suppliers,
    ).replace(supplier.copyWith(isActive: false, updatedAt: DateTime.now()));
  }

  // Activate supplier
  Future<bool> activateSupplier(int id) async {
    final supplier = await getSupplierById(id);
    if (supplier == null) return false;

    return update(
      suppliers,
    ).replace(supplier.copyWith(isActive: true, updatedAt: DateTime.now()));
  }
}
