// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_dao.dart';

// ignore_for_file: type=lint
mixin _$TransactionDaoMixin on DatabaseAccessor<AppDatabase> {
  $VehicleTypesTable get vehicleTypes => attachedDatabase.vehicleTypes;
  $DriversTable get drivers => attachedDatabase.drivers;
  $VehiclesTable get vehicles => attachedDatabase.vehicles;
  $CustomersTable get customers => attachedDatabase.customers;
  $SuppliersTable get suppliers => attachedDatabase.suppliers;
  $TransportersTable get transporters => attachedDatabase.transporters;
  $MaterialsTable get materials => attachedDatabase.materials;
  $LocationsTable get locations => attachedDatabase.locations;
  $UsersTable get users => attachedDatabase.users;
  $WeighbridgeTransactionsTable get weighbridgeTransactions =>
      attachedDatabase.weighbridgeTransactions;
  TransactionDaoManager get managers => TransactionDaoManager(this);
}

class TransactionDaoManager {
  final _$TransactionDaoMixin _db;
  TransactionDaoManager(this._db);
  $$VehicleTypesTableTableManager get vehicleTypes =>
      $$VehicleTypesTableTableManager(_db.attachedDatabase, _db.vehicleTypes);
  $$DriversTableTableManager get drivers =>
      $$DriversTableTableManager(_db.attachedDatabase, _db.drivers);
  $$VehiclesTableTableManager get vehicles =>
      $$VehiclesTableTableManager(_db.attachedDatabase, _db.vehicles);
  $$CustomersTableTableManager get customers =>
      $$CustomersTableTableManager(_db.attachedDatabase, _db.customers);
  $$SuppliersTableTableManager get suppliers =>
      $$SuppliersTableTableManager(_db.attachedDatabase, _db.suppliers);
  $$TransportersTableTableManager get transporters =>
      $$TransportersTableTableManager(_db.attachedDatabase, _db.transporters);
  $$MaterialsTableTableManager get materials =>
      $$MaterialsTableTableManager(_db.attachedDatabase, _db.materials);
  $$LocationsTableTableManager get locations =>
      $$LocationsTableTableManager(_db.attachedDatabase, _db.locations);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db.attachedDatabase, _db.users);
  $$WeighbridgeTransactionsTableTableManager get weighbridgeTransactions =>
      $$WeighbridgeTransactionsTableTableManager(
        _db.attachedDatabase,
        _db.weighbridgeTransactions,
      );
}
