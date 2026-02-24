import 'package:drift/drift.dart';
import 'database.dart';

class Seeder {
  final AppDatabase db;

  Seeder(this.db);

  Future<void> seed() async {
    await _seedVehicleTypes();
    await _seedVehicles();
    await _seedMaterials();
    await _seedCustomers();
    await _seedSuppliers();
    await _seedDrivers();
    await _seedLocations();
    await _seedTransporters();
    await _seedWeighbridges();
    await _seedUsers();
    await _seedTransactions(); // Add sample transactions
  }

  Future<void> _seedVehicles() async {
    final count = await db.vehicleDao.getAllVehicles();
    if (count.isNotEmpty) return;

    final vehicles = List.generate(
      20,
      (i) => VehiclesCompanion(
        registrationNumber: Value('MH-12-AB-${1000 + i}'),
        ownerCompanyName: Value('Transport Co ${i + 1}'),
        driverName: Value('Driver ${i + 1}'),
        driverContactNumber: Value('98765432${i.toString().padLeft(2, '0')}'),
        tareWeight: Value(5000.0 + (i * 100)),
        isActive: const Value(true),
      ),
    );

    for (var v in vehicles) {
      await db.vehicleDao.createVehicle(v);
    }
  }

  Future<void> _seedMaterials() async {
    final count = await db.materialDao.getAllMaterials();
    if (count.isNotEmpty) return;

    final materials = [
      'Coal',
      'Iron Ore',
      'Sand',
      'Limestone',
      'Bauxite',
      'Cement',
      'Steel',
      'Fly Ash',
      'Gypsum',
      'Clinker',
      'Aggregate 10mm',
      'Aggregate 20mm',
      'Bricks',
      'Slag',
      'Dolomite',
      'Manganese',
      'Quartz',
      'Feldspar',
      'Clay',
      'Granite',
    ];

    for (var i = 0; i < materials.length; i++) {
      await db.materialDao.createMaterial(
        MaterialsCompanion(
          materialCode: Value('MAT-${100 + i}'),
          materialName: Value(materials[i]),
          category: Value('Raw Material'),
          isActive: const Value(true),
        ),
      );
    }
  }

  Future<void> _seedCustomers() async {
    final count = await db.customerDao.getAllCustomers();
    if (count.isNotEmpty) return;

    final customers = List.generate(
      20,
      (i) => CustomersCompanion(
        customerCode: Value('CUST-${100 + i}'),
        customerName: Value('Customer Enterprise ${i + 1}'),
        contactPerson: Value('Manager ${i + 1}'),
        cityState: Value('Mumbai, MH'),
        isActive: const Value(true),
      ),
    );

    for (var c in customers) {
      await db.customerDao.createCustomer(c);
    }
  }

  Future<void> _seedSuppliers() async {
    final count = await db.supplierDao.getAllSuppliers();
    if (count.isNotEmpty) return;

    final suppliers = List.generate(
      20,
      (i) => SuppliersCompanion(
        supplierCode: Value('SUPP-${100 + i}'),
        supplierName: Value('Mining Corp ${i + 1}'),
        contactPerson: Value('Sales Rep ${i + 1}'),
        cityState: Value('Nagpur, MH'),
        isActive: const Value(true),
      ),
    );

    for (var s in suppliers) {
      await db.supplierDao.createSupplier(s);
    }
  }

  Future<void> _seedDrivers() async {
    final count = await db.driverDao.getAllDrivers();
    if (count.isNotEmpty) return;

    final drivers = List.generate(
      20,
      (i) => DriversCompanion(
        driverId: Value('DRV-${100 + i}'),
        driverName: Value('Driver Name ${i + 1}'),
        licenseNumber: Value('DL-MH-${1000 + i}'),
        contactNumber: Value('99887766${i.toString().padLeft(2, '0')}'),
        isActive: const Value(true),
      ),
    );

    for (var d in drivers) {
      await db.driverDao.createDriver(d);
    }
  }

  Future<void> _seedLocations() async {
    final count = await db.locationDao.getAllLocations();
    if (count.isNotEmpty) return;

    final locations = List.generate(
      20,
      (i) => LocationsCompanion(
        branchCode: Value('LOC-${100 + i}'),
        branchName: Value('Site Location ${i + 1}'),
        address: Value('Industrial Area Phase ${i + 1}'),
        isActive: const Value(true),
      ),
    );

    for (var l in locations) {
      await db.locationDao.createLocation(l);
    }
  }

  Future<void> _seedTransporters() async {
    final count = await db.transporterDao.getAllTransporters();
    if (count.isNotEmpty) return;

    final transporters = List.generate(
      20,
      (i) => TransportersCompanion(
        transporterCode: Value('TRANS-${100 + i}'),
        transporterName: Value('Logistics Provider ${i + 1}'),
        contactPerson: Value('Ops Manager ${i + 1}'),
        isActive: const Value(true),
      ),
    );

    for (var t in transporters) {
      await db.transporterDao.createTransporter(t);
    }
  }

  Future<void> _seedWeighbridges() async {
    final count = await db.weighbridgeDao.getAllWeighbridges();
    if (count.isNotEmpty) return;

    final weighbridges = List.generate(
      5,
      (i) => WeighbridgesCompanion(
        weighbridgeId: Value('WB-0${i + 1}'),
        weighbridgeName: Value('Weighbridge ${i + 1}'),
        location: Value('Gate ${i + 1}'),
        isActive: const Value(true),
      ),
    );

    for (var w in weighbridges) {
      await db.weighbridgeDao.createWeighbridge(w);
    }
  }

  Future<void> _seedVehicleTypes() async {
    final count = await db.vehicleTypeDao.getAllVehicleTypes();
    if (count.isNotEmpty) return;

    final types = ['Truck', 'Trailer', 'Dumper', 'Tanker', 'Container'];
    for (var t in types) {
      await db.vehicleTypeDao.createVehicleType(
        VehicleTypesCompanion(
          typeCode: Value(t.toUpperCase()),
          typeName: Value(t),
          isActive: const Value(true),
        ),
      );
    }
  }

  Future<void> _seedUsers() async {
    // Assuming user seeding might be handled elsewhere or simpler
    final count = await db.userDao.getAllUsers();
    if (count.isNotEmpty) return;

    await db.userDao.createUser(
      UsersCompanion(
        username: const Value('admin'),
        password: const Value('admin123'),
        fullName: const Value('System Administrator'),
        role: const Value('Admin'),
        isActive: const Value(true),
      ),
    );
    await db.userDao.createUser(
      UsersCompanion(
        username: const Value('operator'),
        password: const Value('op123'),
        fullName: const Value('Weighbridge Operator'),
        role: const Value('Operator'),
        isActive: const Value(true),
      ),
    );
  }

  Future<void> _seedTransactions() async {
    final count = await db.transactionDao.getAllTransactions();
    if (count.isNotEmpty) return;

    // Get some master data to use in transactions
    final vehicles = await db.vehicleDao.getAllVehicles();
    final materials = await db.materialDao.getAllMaterials();
    final customers = await db.customerDao.getAllCustomers();
    final suppliers = await db.supplierDao.getAllSuppliers();
    final locations = await db.locationDao.getAllLocations();
    final weighbridges = await db.weighbridgeDao.getAllWeighbridges();

    if (vehicles.isEmpty ||
        materials.isEmpty ||
        customers.isEmpty ||
        suppliers.isEmpty ||
        locations.isEmpty ||
        weighbridges.isEmpty) {
      return; // Can't seed transactions without master data
    }

    // Create 15 sample transactions with varied statuses
    final now = DateTime.now();

    for (var i = 0; i < 15; i++) {
      final vehicle = vehicles[i % vehicles.length];
      final material = materials[i % materials.length];
      final customer = customers[i % customers.length];
      final supplier = suppliers[i % suppliers.length];
      final loadingLoc = locations[i % locations.length];
      final unloadingLoc = locations[(i + 1) % locations.length];
      final weighbridge = weighbridges[i % weighbridges.length];

      final ticketDate = now.subtract(Duration(days: i));
      final grossWeight = 25000.0 + (i * 500);
      final tareWeight = 8000.0 + (i * 100);
      final netWeight = grossWeight - tareWeight;

      // Vary the status: most completed, some pending
      String status;
      DateTime? grossWeightTime;
      DateTime? tareWeightTime;

      if (i < 12) {
        // Completed transactions
        status = 'COMPLETED';
        grossWeightTime = ticketDate.add(const Duration(minutes: 5));
        tareWeightTime = ticketDate.add(const Duration(hours: 2));
      } else if (i < 14) {
        // Pending tare weight
        status = 'PENDING_TARE';
        grossWeightTime = ticketDate.add(const Duration(minutes: 5));
        tareWeightTime = null;
      } else {
        // Pending gross weight
        status = 'PENDING_GROSS';
        grossWeightTime = null;
        tareWeightTime = null;
      }

      await db.transactionDao.createTransaction(
        WeighbridgeTransactionsCompanion(
          ticketNumber: Value('TKT-${(1000 + i).toString()}'),
          ticketDate: Value(ticketDate),
          vehicleNumber: Value(vehicle.registrationNumber),
          weighbridgeNo: Value(weighbridge.weighbridgeId),
          companyName: Value(supplier.supplierName),
          partyName: Value(customer.customerName),
          owner: Value(vehicle.ownerCompanyName ?? 'N/A'),
          materialName: Value(material.materialName),
          loadingPlace: Value(loadingLoc.branchName),
          unloadingPlace: Value(unloadingLoc.branchName),
          grossWeight: Value(status != 'PENDING_GROSS' ? grossWeight : null),
          grossWeightTime: Value(grossWeightTime),
          tareWeight: Value(status == 'COMPLETED' ? tareWeight : null),
          tareWeightTime: Value(tareWeightTime),
          netWeight: Value(status == 'COMPLETED' ? netWeight : null),
          remarks: Value(i % 3 == 0 ? 'Sample transaction ${i + 1}' : null),
          status: Value(status),
        ),
      );
    }
  }
}
