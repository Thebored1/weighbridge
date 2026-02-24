// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_dao.dart';

// ignore_for_file: type=lint
mixin _$SettingsDaoMixin on DatabaseAccessor<AppDatabase> {
  $CompanySettingsTable get companySettings => attachedDatabase.companySettings;
  $TicketConfigurationsTable get ticketConfigurations =>
      attachedDatabase.ticketConfigurations;
  SettingsDaoManager get managers => SettingsDaoManager(this);
}

class SettingsDaoManager {
  final _$SettingsDaoMixin _db;
  SettingsDaoManager(this._db);
  $$CompanySettingsTableTableManager get companySettings =>
      $$CompanySettingsTableTableManager(
        _db.attachedDatabase,
        _db.companySettings,
      );
  $$TicketConfigurationsTableTableManager get ticketConfigurations =>
      $$TicketConfigurationsTableTableManager(
        _db.attachedDatabase,
        _db.ticketConfigurations,
      );
}
