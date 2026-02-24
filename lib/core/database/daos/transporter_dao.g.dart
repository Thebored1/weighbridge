// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transporter_dao.dart';

// ignore_for_file: type=lint
mixin _$TransporterDaoMixin on DatabaseAccessor<AppDatabase> {
  $TransportersTable get transporters => attachedDatabase.transporters;
  TransporterDaoManager get managers => TransporterDaoManager(this);
}

class TransporterDaoManager {
  final _$TransporterDaoMixin _db;
  TransporterDaoManager(this._db);
  $$TransportersTableTableManager get transporters =>
      $$TransportersTableTableManager(_db.attachedDatabase, _db.transporters);
}
