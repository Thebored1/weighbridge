import 'package:drift/drift.dart';
import '../database.dart';

part 'customer_dao.g.dart';

@DriftAccessor(tables: [Customers])
class CustomerDao extends DatabaseAccessor<AppDatabase>
    with _$CustomerDaoMixin {
  CustomerDao(AppDatabase db) : super(db);

  // Create a new customer
  Future<int> createCustomer(CustomersCompanion customer) {
    return into(customers).insert(customer);
  }

  // Update a customer
  Future<bool> updateCustomer(Insertable<Customer> customer) {
    return update(customers).replace(customer);
  }

  // Get customer by ID
  Future<Customer?> getCustomerById(int id) {
    return (select(customers)..where((c) => c.id.equals(id))).getSingleOrNull();
  }

  // Get customer by code
  Future<Customer?> getCustomerByCode(String customerCode) {
    return (select(
      customers,
    )..where((c) => c.customerCode.equals(customerCode))).getSingleOrNull();
  }

  // Get all active customers
  Future<List<Customer>> getActiveCustomers() {
    return (select(customers)
          ..where((c) => c.isActive.equals(true))
          ..orderBy([(c) => OrderingTerm.asc(c.customerName)]))
        .get();
  }

  // Get all customers
  Future<List<Customer>> getAllCustomers() {
    return (select(
      customers,
    )..orderBy([(c) => OrderingTerm.asc(c.customerName)])).get();
  }

  // Watch all customers
  Stream<List<Customer>> watchAllCustomers() {
    return (select(
      customers,
    )..orderBy([(c) => OrderingTerm.asc(c.customerName)])).watch();
  }

  // Search customers
  Future<List<Customer>> searchCustomers(String query) {
    return (select(customers)
          ..where(
            (c) =>
                c.customerCode.like('%$query%') |
                c.customerName.like('%$query%') |
                c.contactPerson.like('%$query%'),
          )
          ..orderBy([(c) => OrderingTerm.asc(c.customerName)]))
        .get();
  }

  // Delete customer
  Future<int> deleteCustomer(int id) {
    return (delete(customers)..where((c) => c.id.equals(id))).go();
  }

  // Deactivate customer
  Future<bool> deactivateCustomer(int id) async {
    final customer = await getCustomerById(id);
    if (customer == null) return false;

    return update(
      customers,
    ).replace(customer.copyWith(isActive: false, updatedAt: DateTime.now()));
  }

  // Activate customer
  Future<bool> activateCustomer(int id) async {
    final customer = await getCustomerById(id);
    if (customer == null) return false;

    return update(
      customers,
    ).replace(customer.copyWith(isActive: true, updatedAt: DateTime.now()));
  }
}
