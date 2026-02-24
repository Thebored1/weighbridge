import 'package:drift/drift.dart';
import 'package:weighbridge/core/database/database.dart';
import 'package:weighbridge/core/database/database_provider.dart';

/// Example usage of the Weighbridge Database
///
/// This file demonstrates how to use the database and DAOs
/// for common operations in the weighbridge application.

class DatabaseExamples {
  final AppDatabase db = DatabaseProvider().database;

  // ==================== VEHICLE EXAMPLES ====================

  /// Create a new vehicle
  Future<int> createVehicleExample() async {
    final vehicleId = await db.vehicleDao.createVehicle(
      VehiclesCompanion.insert(
        registrationNumber: 'CG11AC2623',
        ownerCompanyName: Value('ABC Transport Ltd'),
        tareWeight: Value(6700.0),
        isActive: Value(true),
      ),
    );
    return vehicleId;
  }

  /// Get all active vehicles
  Future<List<Vehicle>> getActiveVehiclesExample() async {
    return await db.vehicleDao.getActiveVehicles();
  }

  /// Search vehicles by registration number
  Future<List<Vehicle>> searchVehiclesExample(String query) async {
    return await db.vehicleDao.searchVehicles(query);
  }

  // ==================== MATERIAL EXAMPLES ====================

  /// Create a new material
  Future<int> createMaterialExample() async {
    final materialId = await db.materialDao.createMaterial(
      MaterialsCompanion.insert(
        materialCode: 'MAT001',
        materialName: 'Coal',
        category: Value('Raw Material'),
        ratePerUnit: Value(500.0),
        isActive: Value(true),
      ),
    );
    return materialId;
  }

  /// Get all active materials
  Future<List<Material>> getActiveMaterialsExample() async {
    return await db.materialDao.getActiveMaterials();
  }

  // ==================== CUSTOMER EXAMPLES ====================

  /// Create a new customer
  Future<int> createCustomerExample() async {
    final customerId = await db.customerDao.createCustomer(
      CustomersCompanion.insert(
        customerCode: 'CUST001',
        customerName: 'XYZ Industries',
        contactPerson: Value('John Doe'),
        phoneNumber: Value('+91 9876543210'),
        email: Value('john@xyz.com'),
        gstNumber: Value('22AAAAA0000A1Z5'),
        isActive: Value(true),
      ),
    );
    return customerId;
  }

  /// Get all active customers
  Future<List<Customer>> getActiveCustomersExample() async {
    return await db.customerDao.getActiveCustomers();
  }

  // ==================== TRANSACTION EXAMPLES ====================

  /// Create a new weighbridge transaction (Pending Gross)
  Future<int> createTransactionExample() async {
    // Generate ticket number
    final ticketNumber = await db.transactionDao.generateTicketNumber();

    final transactionId = await db.transactionDao.createTransaction(
      WeighbridgeTransactionsCompanion.insert(
        ticketNumber: ticketNumber,
        vehicleNumber: Value('CG11AC2623'),
        companyName: Value('ABC Transport Ltd'),
        partyName: Value('XYZ Industries'),
        materialName: Value('Coal'),
        loadingPlace: Value('Bilaspur Plant'),
        unloadingPlace: Value('Raipur Plant'),
        weighbridgeNo: Value('WB-01'),
        status: Value('PENDING_GROSS'),
      ),
    );
    return transactionId;
  }

  /// Update gross weight for a transaction
  Future<bool> updateGrossWeightExample(int transactionId) async {
    return await db.transactionDao.updateGrossWeight(
      transactionId: transactionId,
      grossWeight: 9900.0,
      grossWeightTime: DateTime.now(),
    );
  }

  /// Update tare weight and complete transaction
  Future<bool> completeTransactionExample(int transactionId) async {
    return await db.transactionDao.updateTareWeightAndComplete(
      transactionId: transactionId,
      tareWeight: 6700.0,
      tareWeightTime: DateTime.now(),
    );
  }

  /// Get all pending gross transactions
  Future<List<WeighbridgeTransaction>> getPendingGrossExample() async {
    return await db.transactionDao.getPendingGrossTransactions();
  }

  /// Get completed transactions
  Future<List<WeighbridgeTransaction>> getCompletedTransactionsExample() async {
    return await db.transactionDao.getCompletedTransactions(limit: 50);
  }

  /// Search transactions by vehicle number
  Future<List<WeighbridgeTransaction>> searchTransactionsExample(
    String vehicleNumber,
  ) async {
    return await db.transactionDao.searchByVehicleNumber(vehicleNumber);
  }

  /// Search transactions by date range
  Future<List<WeighbridgeTransaction>> searchByDateRangeExample(
    DateTime startDate,
    DateTime endDate,
  ) async {
    return await db.transactionDao.searchByDateRange(startDate, endDate);
  }

  // ==================== USER EXAMPLES ====================

  /// Create a new user
  Future<int> createUserExample() async {
    final userId = await db.userDao.createUser(
      UsersCompanion.insert(
        username: 'admin',
        password: 'admin123', // Should be hashed in production
        fullName: 'Administrator',
        role: 'Admin',
        email: Value('admin@weighbridge.com'),
        isActive: Value(true),
      ),
    );
    return userId;
  }

  /// Authenticate user
  Future<User?> authenticateUserExample(
    String username,
    String password,
  ) async {
    return await db.userDao.authenticateUser(username, password);
  }

  // ==================== SETTINGS EXAMPLES ====================

  /// Save company settings
  Future<int> saveCompanySettingsExample() async {
    return await db.settingsDao.saveCompanySettings(
      CompanySettingsCompanion.insert(
        companyName: 'ABC Weighbridge Ltd',
        address: Value('123 Main Street, City, State - 123456'),
        phoneEmail: Value('+91 1234567890 | info@abc.com'),
        gstNumber: Value('22AAAAA0000A1Z5'),
        weighbridgeCapacity: Value(100000.0),
        ticketPrefixFormat: Value('WB-'),
        financialYearStart: Value('April'),
      ),
    );
  }

  /// Get company settings
  Future<CompanySetting?> getCompanySettingsExample() async {
    return await db.settingsDao.getCompanySettings();
  }

  /// Save ticket configuration
  Future<int> saveTicketConfigExample() async {
    return await db.settingsDao.saveTicketConfiguration(
      TicketConfigurationsCompanion.insert(
        headerText: Value('ABC Weighbridge Ltd\nWeighbridge Ticket'),
        footerText: Value('Thank you for your business'),
        numberOfCopies: Value(2),
        barcodeQrEnabled: Value(true),
      ),
    );
  }

  // ==================== CLEANUP ====================

  /// Close database connection
  Future<void> closeDatabase() async {
    await DatabaseProvider().close();
  }
}
