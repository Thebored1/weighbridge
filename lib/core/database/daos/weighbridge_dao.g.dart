// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weighbridge_dao.dart';

// ignore_for_file: type=lint
mixin _$WeighbridgeDaoMixin on DatabaseAccessor<AppDatabase> {
  $WeighbridgesTable get weighbridges => attachedDatabase.weighbridges;
  WeighbridgeDaoManager get managers => WeighbridgeDaoManager(this);
}

class WeighbridgeDaoManager {
  final _$WeighbridgeDaoMixin _db;
  WeighbridgeDaoManager(this._db);
  $$WeighbridgesTableTableManager get weighbridges =>
      $$WeighbridgesTableTableManager(_db.attachedDatabase, _db.weighbridges);
}
