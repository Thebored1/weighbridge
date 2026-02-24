import 'package:drift/drift.dart';
import '../database.dart';

part 'settings_dao.g.dart';

@DriftAccessor(tables: [CompanySettings, TicketConfigurations])
class SettingsDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(AppDatabase db) : super(db);

  // ==================== COMPANY SETTINGS ====================

  // Get company settings (singleton)
  Future<CompanySetting?> getCompanySettings() {
    return (select(companySettings)..limit(1)).getSingleOrNull();
  }

  // Create or update company settings
  Future<int> saveCompanySettings(CompanySettingsCompanion settings) async {
    final existing = await getCompanySettings();
    if (existing == null) {
      return into(companySettings).insert(settings);
    } else {
      await update(companySettings).replace(
        existing.copyWith(
          companyName: settings.companyName.value,
          address: Value(settings.address.value),
          phoneEmail: Value(settings.phoneEmail.value),
          gstNumber: Value(settings.gstNumber.value),
          weighbridgeCapacity: Value(settings.weighbridgeCapacity.value),
          ticketPrefixFormat: Value(settings.ticketPrefixFormat.value),
          financialYearStart: Value(settings.financialYearStart.value),
          updatedAt: DateTime.now(),
        ),
      );
      return existing.id;
    }
  }

  // ==================== TICKET CONFIGURATION ====================

  // Get ticket configuration (singleton)
  Future<TicketConfiguration?> getTicketConfiguration() {
    return (select(ticketConfigurations)..limit(1)).getSingleOrNull();
  }

  // Create or update ticket configuration
  Future<int> saveTicketConfiguration(
    TicketConfigurationsCompanion config,
  ) async {
    final existing = await getTicketConfiguration();
    if (existing == null) {
      return into(ticketConfigurations).insert(config);
    } else {
      await update(ticketConfigurations).replace(
        existing.copyWith(
          headerText: Value(config.headerText.value),
          footerText: Value(config.footerText.value),
          numberOfCopies: config.numberOfCopies.value,
          barcodeQrEnabled: config.barcodeQrEnabled.value,
          updatedAt: DateTime.now(),
        ),
      );
      return existing.id;
    }
  }
}
