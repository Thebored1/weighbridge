import 'package:flutter/material.dart';
import 'package:drift/drift.dart' as drift;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_libserialport/flutter_libserialport.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/database/database_provider.dart';
import '../services/weighbridge_service.dart';
import '../models/serial_settings.dart';
import '../../../../core/database/database.dart' as db;

class ConfigurationScreen extends StatefulWidget {
  const ConfigurationScreen({super.key});

  @override
  State<ConfigurationScreen> createState() => _ConfigurationScreenState();
}

class _ConfigurationScreenState extends State<ConfigurationScreen> {
  final _database = DatabaseProvider().database;
  String _selectedItem = "Vehicle";
  bool _isFormVisible = false;
  int? _editingId;

  // --- Vehicle Controllers ---
  final _vehicleRegNoController = TextEditingController();
  final _vehicleOwnerController = TextEditingController();
  final _vehicleDriverNameController = TextEditingController();
  final _vehicleDriverContactController = TextEditingController();
  final _vehicleTareWeightController = TextEditingController();
  String _vehicleType = "Truck";
  String _vehicleStatus = "Active";

  // --- Material Controllers ---
  final _materialCodeController = TextEditingController();
  final _materialNameController = TextEditingController();
  final _materialHsnController = TextEditingController();
  final _materialRateController = TextEditingController();
  String _materialCategory = "Raw Material";
  String _materialUom = "MT";
  String _materialStatus = "Active";

  // --- Customer Controllers ---
  final _custCodeController = TextEditingController();
  final _custNameController = TextEditingController();
  final _custContactController = TextEditingController();
  final _custPhoneController = TextEditingController();
  final _custEmailController = TextEditingController();
  final _custAddressController = TextEditingController();
  final _custCityController = TextEditingController();
  final _custGstController = TextEditingController();
  String _custStatus = "Active";

  // --- Supplier Controllers ---
  final _suppCodeController = TextEditingController();
  final _suppNameController = TextEditingController();
  final _suppContactController = TextEditingController();
  final _suppPhoneController = TextEditingController();
  final _suppEmailController = TextEditingController();
  final _suppAddressController = TextEditingController();
  final _suppCityController = TextEditingController();
  final _suppGstController = TextEditingController();
  String _suppStatus = "Active";

  // --- User Controllers ---
  final _userUsernameController = TextEditingController();
  final _userPasswordController = TextEditingController();
  final _userFullNameController = TextEditingController();
  String _userRole = "Operator";
  final _userEmailController = TextEditingController();
  final _userPhoneController = TextEditingController();
  final _userBranchController = TextEditingController();
  String _userStatus = "Active";

  // --- Driver Controllers ---
  final _driverIdController = TextEditingController();
  final _driverNameController = TextEditingController();
  final _driverLicenseController = TextEditingController();
  final _driverContactController = TextEditingController();
  final _driverAddressController = TextEditingController();
  final _driverCompanyController = TextEditingController();
  String _driverStatus = "Active";

  // --- Location Controllers ---
  final _locBranchCodeController = TextEditingController();
  final _locBranchNameController = TextEditingController();
  final _locAddressController = TextEditingController();
  final _locWeighbridgeCapacityController = TextEditingController();
  final _locContactPersonController = TextEditingController();
  String _locStatus = "Active";

  // --- Vehicle Type Controllers ---
  final _typeCodeController = TextEditingController();
  final _typeNameController = TextEditingController();
  final _typeAvgTareController = TextEditingController();
  final _typeDescController = TextEditingController();

  // --- Transporter Controllers ---
  final _transCodeController = TextEditingController();
  final _transNameController = TextEditingController();
  final _transContactController = TextEditingController();
  final _transPhoneEmailController = TextEditingController();
  final _transAddressController = TextEditingController();
  final _transGstController = TextEditingController();
  String _transStatus = "Active";

  // --- Ticket Config Controllers ---
  final _ticketHeaderController = TextEditingController();
  final _ticketFooterController = TextEditingController();
  final _ticketCopiesController = TextEditingController();
  String _ticketBarcode = "Enabled";

  // --- Company Settings Controllers ---
  final _compNameController = TextEditingController();
  final _compAddressController = TextEditingController();
  final _compPhoneEmailController = TextEditingController();
  final _compGstController = TextEditingController();
  final _compCapacityController = TextEditingController();
  final _compTicketPrefixController = TextEditingController();
  final _compFinYearController = TextEditingController();

  // --- Weighbridge (Serial) Controllers ---
  // Using simple variables for dropdown state as they are not text inputs
  String _wbPortName = "";
  int _wbBaudRate = 9600;
  int _wbDataBits = 8;
  int _wbParity = 0;
  int _wbStopBits = 1;
  int _wbFlowControl = 0;
  List<String> _availablePorts = []; // To be populated

  final List<String> _menuItems = [
    "Vehicle",
    "Material",
    "Customer",
    "Supplier",
    "User",
    "Driver",
    "Location",
    "Vehicle Type",
    "Transporter",
    "Company Settings",
    "Ticket Config",
    "Weighbridge",
  ];

  @override
  void initState() {
    super.initState();
    // Load singletons initially
    _loadSingletons();
  }

  Future<void> _loadSingletons() async {
    // Load Company Settings
    final settings = await _database.settingsDao.getCompanySettings();
    if (settings != null) {
      _compNameController.text = settings.companyName;
      _compAddressController.text = settings.address ?? '';
      _compPhoneEmailController.text = settings.phoneEmail ?? '';
      _compGstController.text = settings.gstNumber ?? '';
      _compCapacityController.text =
          settings.weighbridgeCapacity?.toString() ?? '';
      _compTicketPrefixController.text = settings.ticketPrefixFormat ?? '';
      _compFinYearController.text = settings.financialYearStart ?? '';
    }

    // Load Ticket Config
    final config = await _database.settingsDao.getTicketConfiguration();
    if (config != null) {
      _ticketHeaderController.text = config.headerText ?? '';
      _ticketFooterController.text = config.footerText ?? '';
      _ticketCopiesController.text = config.numberOfCopies.toString();
      _ticketBarcode = config.barcodeQrEnabled ? "Enabled" : "Disabled";
    }

    // Load Serial Settings
    _loadSerialSettings();
  }

  Future<void> _loadSerialSettings() async {
    try {
      _availablePorts = SerialPort.availablePorts;
    } catch (e) {
      debugPrint("Error detecting ports: $e");
      _availablePorts = [];
    }

    if (_availablePorts.isEmpty) {
      // No ports found or fallback removed per user request
    }

    final prefs = await SharedPreferences.getInstance();
    _wbPortName = prefs.getString('wb_port') ?? "";
    _wbBaudRate = prefs.getInt('wb_baud') ?? 9600;
    _wbDataBits = prefs.getInt('wb_bits') ?? 8;
    _wbParity = prefs.getInt('wb_parity') ?? 0;
    _wbStopBits = prefs.getInt('wb_stop') ?? 1;
    _wbFlowControl = prefs.getInt('wb_flow') ?? 0;

    if (_wbPortName.isNotEmpty && !_availablePorts.contains(_wbPortName)) {
      _availablePorts.add(_wbPortName);
    }

    setState(() {});
  }

  @override
  void dispose() {
    _vehicleRegNoController.dispose();
    _vehicleOwnerController.dispose();
    _vehicleDriverNameController.dispose();
    _vehicleDriverContactController.dispose();
    _vehicleTareWeightController.dispose();

    _materialCodeController.dispose();
    _materialNameController.dispose();
    _materialHsnController.dispose();
    _materialRateController.dispose();

    _custCodeController.dispose();
    _custNameController.dispose();
    _custContactController.dispose();
    _custPhoneController.dispose();
    _custEmailController.dispose();
    _custAddressController.dispose();
    _custCityController.dispose();
    _custGstController.dispose();

    _suppCodeController.dispose();
    _suppNameController.dispose();
    _suppContactController.dispose();
    _suppPhoneController.dispose();
    _suppEmailController.dispose();
    _suppAddressController.dispose();
    _suppCityController.dispose();
    _suppGstController.dispose();

    _userUsernameController.dispose();
    _userPasswordController.dispose();
    _userFullNameController.dispose();
    _userEmailController.dispose();
    _userPhoneController.dispose();
    _userBranchController.dispose();

    _driverIdController.dispose();
    _driverNameController.dispose();
    _driverLicenseController.dispose();
    _driverContactController.dispose();
    _driverAddressController.dispose();
    _driverCompanyController.dispose();

    _locBranchCodeController.dispose();
    _locBranchNameController.dispose();
    _locAddressController.dispose();
    _locWeighbridgeCapacityController.dispose();
    _locContactPersonController.dispose();

    _typeCodeController.dispose();
    _typeNameController.dispose();
    _typeAvgTareController.dispose();
    _typeDescController.dispose();

    _transCodeController.dispose();
    _transNameController.dispose();
    _transContactController.dispose();
    _transPhoneEmailController.dispose();
    _transAddressController.dispose();
    _transGstController.dispose();

    _ticketHeaderController.dispose();
    _ticketFooterController.dispose();
    _ticketCopiesController.dispose();

    _compNameController.dispose();
    _compAddressController.dispose();
    _compPhoneEmailController.dispose();
    _compGstController.dispose();
    _compCapacityController.dispose();
    _compTicketPrefixController.dispose();
    _compFinYearController.dispose();

    super.dispose();
  }

  void _resetForm() {
    setState(() {
      _editingId = null;
      _isFormVisible = false;
      _clearAllForms();
    });
  }

  void _addNewItem() {
    setState(() {
      _editingId = null;
      _isFormVisible = true;
      _clearAllForms();
    });
  }

  void _clearAllForms() {
    // Clear logic for all entities
    _vehicleRegNoController.clear();
    _vehicleOwnerController.clear();
    _vehicleDriverNameController.clear();
    _vehicleDriverContactController.clear();
    _vehicleTareWeightController.clear();
    _vehicleType = "Truck";
    _vehicleStatus = "Active";
    _materialCodeController.clear();
    _materialNameController.clear();
    _materialHsnController.clear();
    _materialRateController.clear();
    _materialCategory = "Raw Material";
    _materialUom = "MT";
    _materialStatus = "Active";
    _custCodeController.clear();
    _custNameController.clear();
    _custContactController.clear();
    _custPhoneController.clear();
    _custEmailController.clear();
    _custAddressController.clear();
    _custCityController.clear();
    _custGstController.clear();
    _custStatus = "Active";
    _suppCodeController.clear();
    _suppNameController.clear();
    _suppContactController.clear();
    _suppPhoneController.clear();
    _suppEmailController.clear();
    _suppAddressController.clear();
    _suppCityController.clear();
    _suppGstController.clear();
    _suppStatus = "Active";
    _userUsernameController.clear();
    _userPasswordController.clear();
    _userFullNameController.clear();
    _userEmailController.clear();
    _userPhoneController.clear();
    _userBranchController.clear();
    _userRole = "Operator";
    _userStatus = "Active";
    _driverIdController.clear();
    _driverNameController.clear();
    _driverLicenseController.clear();
    _driverContactController.clear();
    _driverAddressController.clear();
    _driverCompanyController.clear();
    _driverStatus = "Active";
    _locBranchCodeController.clear();
    _locBranchNameController.clear();
    _locAddressController.clear();
    _locWeighbridgeCapacityController.clear();
    _locContactPersonController.clear();
    _locStatus = "Active";
    _typeCodeController.clear();
    _typeNameController.clear();
    _typeAvgTareController.clear();
    _typeDescController.clear();
    _transCodeController.clear();
    _transNameController.clear();
    _transContactController.clear();
    _transPhoneEmailController.clear();
    _transAddressController.clear();
    _transGstController.clear();
    _transStatus = "Active";
  }

  void _editItem(dynamic item) {
    setState(() {
      _isFormVisible = true;
      _editingId = item.id;

      if (item is db.Vehicle) {
        _vehicleRegNoController.text = item.registrationNumber;
        _vehicleOwnerController.text = item.ownerCompanyName ?? '';
        _vehicleDriverNameController.text = item.driverName ?? '';
        _vehicleDriverContactController.text = item.driverContactNumber ?? '';
        _vehicleTareWeightController.text = item.tareWeight?.toString() ?? '';
        _vehicleStatus = item.isActive ? "Active" : "Inactive";
      } else if (item is db.Material) {
        _materialCodeController.text = item.materialCode;
        _materialNameController.text = item.materialName;
        _materialHsnController.text = item.hsnSacCode ?? '';
        _materialRateController.text = item.ratePerUnit?.toString() ?? '';
        _materialCategory = item.category ?? "Raw Material";
        _materialStatus = item.isActive ? "Active" : "Inactive";
      } else if (item is db.Customer) {
        _custCodeController.text = item.customerCode;
        _custNameController.text = item.customerName;
        _custContactController.text = item.contactPerson ?? '';
        _custPhoneController.text = item.phoneNumber ?? '';
        _custEmailController.text = item.email ?? '';
        _custAddressController.text = item.address ?? '';
        _custCityController.text = item.cityState ?? '';
        _custGstController.text = item.gstNumber ?? '';
        _custStatus = item.isActive ? "Active" : "Inactive";
      } else if (item is db.Supplier) {
        _suppCodeController.text = item.supplierCode;
        _suppNameController.text = item.supplierName;
        _suppContactController.text = item.contactPerson ?? '';
        _suppPhoneController.text = item.phoneNumber ?? '';
        _suppEmailController.text = item.email ?? '';
        _suppAddressController.text = item.address ?? '';
        _suppCityController.text = item.cityState ?? '';
        _suppGstController.text = item.gstNumber ?? '';
        _suppStatus = item.isActive ? "Active" : "Inactive";
      } else if (item is db.User) {
        _userUsernameController.text = item.username;
        _userPasswordController.text = item.password;
        _userFullNameController.text = item.fullName;
        _userRole = item.role;
        _userEmailController.text = item.email ?? '';
        _userPhoneController.text = item.phoneNumber ?? '';
        _userBranchController.text = item.assignedBranch ?? '';
        _userStatus = item.isActive ? "Active" : "Inactive";
      } else if (item is db.Driver) {
        _driverIdController.text = item.driverId;
        _driverNameController.text = item.driverName;
        _driverLicenseController.text = item.licenseNumber;
        _driverContactController.text = item.contactNumber;
        _driverAddressController.text = item.address ?? '';
        _driverCompanyController.text = item.associatedCompany ?? '';
        _driverStatus = item.isActive ? "Active" : "Inactive";
      } else if (item is db.Location) {
        _locBranchCodeController.text = item.branchCode;
        _locBranchNameController.text = item.branchName;
        _locAddressController.text = item.address ?? '';
        _locWeighbridgeCapacityController.text =
            item.weighbridgeCapacity?.toString() ?? '';
        _locContactPersonController.text = item.contactPerson ?? '';
        _locStatus = item.isActive ? "Active" : "Inactive";
      } else if (item is db.VehicleType) {
        _typeCodeController.text = item.typeCode;
        _typeNameController.text = item.typeName;
        _typeAvgTareController.text = item.averageTareWeight?.toString() ?? '';
        _typeDescController.text = item.description ?? '';
      } else if (item is db.Transporter) {
        _transCodeController.text = item.transporterCode;
        _transNameController.text = item.transporterName;
        _transContactController.text = item.contactPerson ?? '';
        _transPhoneEmailController.text = item.phoneEmail ?? '';
        _transAddressController.text = item.address ?? '';
        _transGstController.text = item.gstNumber ?? '';
        _transStatus = item.isActive ? "Active" : "Inactive";
      }
    });
  }

  Future<void> _deleteItem(int id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Confirm Delete"),
        content: const Text("Are you sure you want to delete this item?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text("Delete"),
          ),
        ],
      ),
    );

    if (confirm == true) {
      if (_selectedItem == "Vehicle") {
        await _database.vehicleDao.deleteVehicle(id);
      } else if (_selectedItem == "Material") {
        await _database.materialDao.deleteMaterial(id);
      } else if (_selectedItem == "Customer") {
        await _database.customerDao.deleteCustomer(id);
      } else if (_selectedItem == "Supplier") {
        await _database.supplierDao.deleteSupplier(id);
      } else if (_selectedItem == "User") {
        await _database.userDao.deleteUser(id);
      } else if (_selectedItem == "Driver") {
        await _database.driverDao.deleteDriver(id);
      } else if (_selectedItem == "Location") {
        await _database.locationDao.deleteLocation(id);
      } else if (_selectedItem == "Vehicle Type") {
        await _database.vehicleTypeDao.deleteVehicleType(id);
      } else if (_selectedItem == "Transporter") {
        await _database.transporterDao.deleteTransporter(id);
      }
      setState(() {});
    }
  }

  // ... (Other Save Methods)
  Future<void> _saveVehicle() async {
    final companion = db.VehiclesCompanion(
      registrationNumber: drift.Value(_vehicleRegNoController.text),
      ownerCompanyName: drift.Value(_vehicleOwnerController.text),
      driverName: drift.Value(_vehicleDriverNameController.text),
      driverContactNumber: drift.Value(_vehicleDriverContactController.text),
      tareWeight: drift.Value(
        double.tryParse(_vehicleTareWeightController.text),
      ),
      isActive: drift.Value(_vehicleStatus == "Active"),
    );
    if (_editingId != null) {
      await _database.vehicleDao.updateVehicle(
        companion.copyWith(id: drift.Value(_editingId!)),
      );
    } else {
      await _database.vehicleDao.createVehicle(companion);
    }
    _resetForm();
  }

  Future<void> _saveMaterial() async {
    final companion = db.MaterialsCompanion(
      materialCode: drift.Value(_materialCodeController.text),
      materialName: drift.Value(_materialNameController.text),
      category: drift.Value(_materialCategory),
      hsnSacCode: drift.Value(_materialHsnController.text),
      ratePerUnit: drift.Value(double.tryParse(_materialRateController.text)),
      isActive: drift.Value(_materialStatus == "Active"),
    );
    if (_editingId != null) {
      await _database.materialDao.updateMaterial(
        companion.copyWith(id: drift.Value(_editingId!)),
      );
    } else {
      await _database.materialDao.createMaterial(companion);
    }
    _resetForm();
  }

  Future<void> _saveCustomer() async {
    final companion = db.CustomersCompanion(
      customerCode: drift.Value(_custCodeController.text),
      customerName: drift.Value(_custNameController.text),
      contactPerson: drift.Value(_custContactController.text),
      phoneNumber: drift.Value(_custPhoneController.text),
      email: drift.Value(_custEmailController.text),
      address: drift.Value(_custAddressController.text),
      cityState: drift.Value(_custCityController.text),
      gstNumber: drift.Value(_custGstController.text),
      isActive: drift.Value(_custStatus == "Active"),
    );
    if (_editingId != null) {
      await _database.customerDao.updateCustomer(
        companion.copyWith(id: drift.Value(_editingId!)),
      );
    } else {
      await _database.customerDao.createCustomer(companion);
    }
    _resetForm();
  }

  Future<void> _saveSupplier() async {
    final companion = db.SuppliersCompanion(
      supplierCode: drift.Value(_suppCodeController.text),
      supplierName: drift.Value(_suppNameController.text),
      contactPerson: drift.Value(_suppContactController.text),
      phoneNumber: drift.Value(_suppPhoneController.text),
      email: drift.Value(_suppEmailController.text),
      address: drift.Value(_suppAddressController.text),
      cityState: drift.Value(_suppCityController.text),
      gstNumber: drift.Value(_suppGstController.text),
      isActive: drift.Value(_suppStatus == "Active"),
    );
    if (_editingId != null) {
      await _database.supplierDao.updateSupplier(
        companion.copyWith(id: drift.Value(_editingId!)),
      );
    } else {
      await _database.supplierDao.createSupplier(companion);
    }
    _resetForm();
  }

  Future<void> _saveUser() async {
    final companion = db.UsersCompanion(
      username: drift.Value(_userUsernameController.text),
      password: drift.Value(_userPasswordController.text),
      fullName: drift.Value(_userFullNameController.text),
      role: drift.Value(_userRole),
      email: drift.Value(_userEmailController.text),
      phoneNumber: drift.Value(_userPhoneController.text),
      assignedBranch: drift.Value(_userBranchController.text),
      isActive: drift.Value(_userStatus == "Active"),
    );
    if (_editingId != null) {
      await _database.userDao.updateUser(
        companion.copyWith(id: drift.Value(_editingId!)),
      );
    } else {
      await _database.userDao.createUser(companion);
    }
    _resetForm();
  }

  Future<void> _saveDriver() async {
    final companion = db.DriversCompanion(
      driverId: drift.Value(_driverIdController.text),
      driverName: drift.Value(_driverNameController.text),
      licenseNumber: drift.Value(_driverLicenseController.text),
      contactNumber: drift.Value(_driverContactController.text),
      address: drift.Value(_driverAddressController.text),
      associatedCompany: drift.Value(_driverCompanyController.text),
      isActive: drift.Value(_driverStatus == "Active"),
    );
    if (_editingId != null) {
      await _database.driverDao.updateDriver(
        companion.copyWith(id: drift.Value(_editingId!)),
      );
    } else {
      await _database.driverDao.createDriver(companion);
    }
    _resetForm();
  }

  Future<void> _saveLocation() async {
    final companion = db.LocationsCompanion(
      branchCode: drift.Value(_locBranchCodeController.text),
      branchName: drift.Value(_locBranchNameController.text),
      address: drift.Value(_locAddressController.text),
      weighbridgeCapacity: drift.Value(
        double.tryParse(_locWeighbridgeCapacityController.text),
      ),
      contactPerson: drift.Value(_locContactPersonController.text),
      isActive: drift.Value(_locStatus == "Active"),
    );
    if (_editingId != null) {
      await _database.locationDao.updateLocation(
        companion.copyWith(id: drift.Value(_editingId!)),
      );
    } else {
      await _database.locationDao.createLocation(companion);
    }
    _resetForm();
  }

  Future<void> _saveVehicleType() async {
    final companion = db.VehicleTypesCompanion(
      typeCode: drift.Value(_typeCodeController.text),
      typeName: drift.Value(_typeNameController.text),
      averageTareWeight: drift.Value(
        double.tryParse(_typeAvgTareController.text),
      ),
      description: drift.Value(_typeDescController.text),
    );
    if (_editingId != null) {
      await _database.vehicleTypeDao.updateVehicleType(
        companion.copyWith(id: drift.Value(_editingId!)),
      );
    } else {
      await _database.vehicleTypeDao.createVehicleType(companion);
    }
    _resetForm();
  }

  Future<void> _saveTransporter() async {
    final companion = db.TransportersCompanion(
      transporterCode: drift.Value(_transCodeController.text),
      transporterName: drift.Value(_transNameController.text),
      contactPerson: drift.Value(_transContactController.text),
      phoneEmail: drift.Value(_transPhoneEmailController.text),
      address: drift.Value(_transAddressController.text),
      gstNumber: drift.Value(_transGstController.text),
      isActive: drift.Value(_transStatus == "Active"),
    );
    if (_editingId != null) {
      await _database.transporterDao.updateTransporter(
        companion.copyWith(id: drift.Value(_editingId!)),
      );
    } else {
      await _database.transporterDao.createTransporter(companion);
    }
    _resetForm();
  }

  Future<void> _saveCompanySettings() async {
    final companion = db.CompanySettingsCompanion(
      companyName: drift.Value(_compNameController.text),
      address: drift.Value(_compAddressController.text),
      phoneEmail: drift.Value(_compPhoneEmailController.text),
      gstNumber: drift.Value(_compGstController.text),
      weighbridgeCapacity: drift.Value(
        double.tryParse(_compCapacityController.text),
      ),
      ticketPrefixFormat: drift.Value(_compTicketPrefixController.text),
      financialYearStart: drift.Value(_compFinYearController.text),
    );
    await _database.settingsDao.saveCompanySettings(companion);
    _loadSingletons(); // Refresh
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Company Settings Saved")));
  }

  Future<void> _saveTicketConfig() async {
    final companion = db.TicketConfigurationsCompanion(
      headerText: drift.Value(_ticketHeaderController.text),
      footerText: drift.Value(_ticketFooterController.text),
      numberOfCopies: drift.Value(
        int.tryParse(_ticketCopiesController.text) ?? 1,
      ),
      barcodeQrEnabled: drift.Value(_ticketBarcode == "Enabled"),
    );
    await _database.settingsDao.saveTicketConfiguration(companion);
    _loadSingletons(); // Refresh
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Ticket Configuration Saved")));
  }

  Future<void> _saveWeighbridgeSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('wb_port', _wbPortName);
    await prefs.setInt('wb_baud', _wbBaudRate);
    await prefs.setInt('wb_bits', _wbDataBits);
    await prefs.setInt('wb_parity', _wbParity);
    await prefs.setInt('wb_stop', _wbStopBits);
    await prefs.setInt('wb_flow', _wbFlowControl);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Connection Settings Saved")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Configuration",
          style: TextStyle(color: AppColors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sidebar
          Container(
            width: 280,
            decoration: const BoxDecoration(
              border: Border(
                right: BorderSide(color: AppColors.veryLightGrey, width: 1),
              ),
            ),
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              itemCount: _menuItems.length,
              itemBuilder: (context, index) {
                return _buildSidebarItem(_menuItems[index]);
              },
            ),
          ),

          // Main Content Area
          Expanded(
            child: Container(
              color: AppColors.veryLightGrey,
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _selectedItem,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                        ),
                      ),
                      if (!_isFormVisible && !_isSingleton(_selectedItem))
                        ElevatedButton.icon(
                          onPressed: _addNewItem,
                          icon: const Icon(Icons.add, size: 18),
                          label: const Text("Add New"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.black,
                            foregroundColor: AppColors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                          ),
                        ),
                      if (_isFormVisible)
                        OutlinedButton.icon(
                          onPressed: _resetForm,
                          icon: const Icon(Icons.arrow_back, size: 18),
                          label: const Text("Back to List"),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.black,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.all(24),
                      child: _isFormVisible || _isSingleton(_selectedItem)
                          ? SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (!_isSingleton(_selectedItem))
                                    Text(
                                      _editingId != null
                                          ? "Edit $_selectedItem"
                                          : "New $_selectedItem",
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.black,
                                      ),
                                    ),
                                  const SizedBox(height: 24),
                                  _buildFormContent(),
                                  const SizedBox(height: 32),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        switch (_selectedItem) {
                                          case "Vehicle":
                                            _saveVehicle();
                                            break;
                                          case "Material":
                                            _saveMaterial();
                                            break;
                                          case "Customer":
                                            _saveCustomer();
                                            break;
                                          case "Supplier":
                                            _saveSupplier();
                                            break;
                                          case "User":
                                            _saveUser();
                                            break;
                                          case "Company Settings":
                                            _saveCompanySettings();
                                            break;
                                          case "Ticket Config":
                                            _saveTicketConfig();
                                            break;
                                          case "Weighbridge":
                                            _saveWeighbridgeSettings();
                                            break;
                                          case "Driver":
                                            _saveDriver();
                                            break;
                                          case "Location":
                                            _saveLocation();
                                            break;
                                          case "Vehicle Type":
                                            _saveVehicleType();
                                            break;
                                          case "Transporter":
                                            _saveTransporter();
                                            break;
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.black,
                                        foregroundColor: AppColors.white,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 32,
                                          vertical: 16,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                      ),
                                      child: const Text("Save"),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : _buildListContent(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool _isSingleton(String item) {
    return item == "Company Settings" ||
        item == "Ticket Config" ||
        item == "Weighbridge";
  }

  Widget _buildListContent() {
    switch (_selectedItem) {
      case "Vehicle":
        return StreamBuilder<List<db.Vehicle>>(
          stream: _database.vehicleDao.watchAllVehicles(),
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text('Error: ${snapshot.error}');
            if (!snapshot.hasData)
              return const Center(child: CircularProgressIndicator());
            final items = snapshot.data!;
            if (items.isEmpty)
              return const Center(child: Text("No vehicles found"));
            return ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  title: Text(
                    item.registrationNumber,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "${item.ownerCompanyName ?? '-'} • ${item.driverName ?? '-'}",
                  ),
                  trailing: _buildActionButtons(item, item.id),
                );
              },
            );
          },
        );
      case "Material":
        return StreamBuilder<List<db.Material>>(
          stream: _database.materialDao.watchAllMaterials(),
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text('Error: ${snapshot.error}');
            if (!snapshot.hasData)
              return const Center(child: CircularProgressIndicator());
            final items = snapshot.data!;
            if (items.isEmpty)
              return const Center(child: Text("No materials found"));
            return ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  title: Text(
                    item.materialName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "${item.materialCode} • ${item.category ?? '-'}",
                  ),
                  trailing: _buildActionButtons(item, item.id),
                );
              },
            );
          },
        );
      case "Customer":
        return StreamBuilder<List<db.Customer>>(
          stream: _database.customerDao.watchAllCustomers(),
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text('Error: ${snapshot.error}');
            if (!snapshot.hasData)
              return const Center(child: CircularProgressIndicator());
            final items = snapshot.data!;
            if (items.isEmpty)
              return const Center(child: Text("No customers found"));
            return ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  title: Text(
                    item.customerName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "${item.customerCode} • ${item.cityState ?? '-'}",
                  ),
                  trailing: _buildActionButtons(item, item.id),
                );
              },
            );
          },
        );
      case "Supplier":
        return StreamBuilder<List<db.Supplier>>(
          stream: _database.supplierDao.watchAllSuppliers(),
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text('Error: ${snapshot.error}');
            if (!snapshot.hasData)
              return const Center(child: CircularProgressIndicator());
            final items = snapshot.data!;
            if (items.isEmpty)
              return const Center(child: Text("No suppliers found"));
            return ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  title: Text(
                    item.supplierName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "${item.supplierCode} • ${item.cityState ?? '-'}",
                  ),
                  trailing: _buildActionButtons(item, item.id),
                );
              },
            );
          },
        );
      case "User":
        return StreamBuilder<List<db.User>>(
          stream: _database.userDao.watchAllUsers(),
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text('Error: ${snapshot.error}');
            if (!snapshot.hasData)
              return const Center(child: CircularProgressIndicator());
            final items = snapshot.data!;
            if (items.isEmpty)
              return const Center(child: Text("No users found"));
            return ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  title: Text(
                    item.fullName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("${item.username} • ${item.role}"),
                  trailing: _buildActionButtons(item, item.id),
                );
              },
            );
          },
        );
      case "Driver":
        return StreamBuilder<List<db.Driver>>(
          stream: _database.driverDao.watchAllDrivers(),
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text('Error: ${snapshot.error}');
            if (!snapshot.hasData)
              return const Center(child: CircularProgressIndicator());
            final items = snapshot.data!;
            if (items.isEmpty)
              return const Center(child: Text("No drivers found"));
            return ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  title: Text(
                    item.driverName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("${item.driverId} • ${item.licenseNumber}"),
                  trailing: _buildActionButtons(item, item.id),
                );
              },
            );
          },
        );
      case "Location":
        return StreamBuilder<List<db.Location>>(
          stream: _database.locationDao.watchAllLocations(),
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text('Error: ${snapshot.error}');
            if (!snapshot.hasData)
              return const Center(child: CircularProgressIndicator());
            final items = snapshot.data!;
            if (items.isEmpty)
              return const Center(child: Text("No locations found"));
            return ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  title: Text(
                    item.branchName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "${item.branchCode} • ${item.contactPerson ?? '-'}",
                  ),
                  trailing: _buildActionButtons(item, item.id),
                );
              },
            );
          },
        );
      case "Vehicle Type":
        return StreamBuilder<List<db.VehicleType>>(
          stream: _database.vehicleTypeDao.watchAllVehicleTypes(),
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text('Error: ${snapshot.error}');
            if (!snapshot.hasData)
              return const Center(child: CircularProgressIndicator());
            final items = snapshot.data!;
            if (items.isEmpty)
              return const Center(child: Text("No types found"));
            return ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  title: Text(
                    item.typeName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("${item.typeCode}"),
                  trailing: _buildActionButtons(item, item.id),
                );
              },
            );
          },
        );
      case "Transporter":
        return StreamBuilder<List<db.Transporter>>(
          stream: _database.transporterDao.watchAllTransporters(),
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text('Error: ${snapshot.error}');
            if (!snapshot.hasData)
              return const Center(child: CircularProgressIndicator());
            final items = snapshot.data!;
            if (items.isEmpty)
              return const Center(child: Text("No transporters found"));
            return ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  title: Text(
                    item.transporterName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "${item.transporterCode} • ${item.contactPerson ?? '-'}",
                  ),
                  trailing: _buildActionButtons(item, item.id),
                );
              },
            );
          },
        );
      default:
        return const Center(child: Text("List View Not Implemented Yet"));
    }
  }

  Widget _buildActionButtons(dynamic item, int id) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.edit, color: Colors.blue),
          onPressed: () => _editItem(item),
        ),
        IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () => _deleteItem(id),
        ),
      ],
    );
  }

  Widget _buildFormContent() {
    switch (_selectedItem) {
      case "Vehicle":
        return Column(
          children: [
            _buildInputRow(
              "Vehicle Registration Number",
              _vehicleRegNoController,
            ),
            _buildDropdownRow(
              "Vehicle Type",
              ["Truck", "Trailer", "Tanker", "Dumper"],
              _vehicleType,
              (val) => setState(() => _vehicleType = val!),
            ),
            _buildInputRow("Owner/Company Name", _vehicleOwnerController),
            _buildInputRow("Driver Name", _vehicleDriverNameController),
            _buildInputRow(
              "Driver Contact Number",
              _vehicleDriverContactController,
            ),
            _buildInputRow(
              "Tare Weight (Kg)",
              _vehicleTareWeightController,
              isNumber: true,
            ),
            _buildDropdownRow(
              "Status",
              ["Active", "Inactive"],
              _vehicleStatus,
              (val) => setState(() => _vehicleStatus = val!),
            ),
          ],
        );
      case "Material":
        return Column(
          children: [
            _buildInputRow("Material Code", _materialCodeController),
            _buildInputRow("Material Name", _materialNameController),
            _buildDropdownRow(
              "Category",
              ["Raw Material", "Finished Goods", "Scrap", "Waste"],
              _materialCategory,
              (val) => setState(() => _materialCategory = val!),
            ),
            _buildDropdownRow(
              "Unit of Measurement",
              ["MT", "Kg", "Ton", "Quintal"],
              _materialUom,
              (val) => setState(() => _materialUom = val!),
            ),
            _buildInputRow("HSN/SAC Code", _materialHsnController),
            _buildInputRow(
              "Rate per Unit",
              _materialRateController,
              isNumber: true,
            ),
            _buildDropdownRow(
              "Status",
              ["Active", "Inactive"],
              _materialStatus,
              (val) => setState(() => _materialStatus = val!),
            ),
          ],
        );
      case "Customer":
        return Column(
          children: [
            _buildInputRow("Customer Code", _custCodeController),
            _buildInputRow("Customer Name", _custNameController),
            _buildInputRow("Contact Person", _custContactController),
            _buildInputRow("Phone Number", _custPhoneController),
            _buildInputRow("Email", _custEmailController),
            _buildInputRow("Address", _custAddressController, maxLines: 3),
            _buildInputRow("City/State", _custCityController),
            _buildInputRow("GST Number / Tax ID", _custGstController),
            _buildDropdownRow(
              "Status",
              ["Active", "Inactive"],
              _custStatus,
              (val) => setState(() => _custStatus = val!),
            ),
          ],
        );
      case "Supplier":
        return Column(
          children: [
            _buildInputRow("Supplier Code", _suppCodeController),
            _buildInputRow("Supplier Name", _suppNameController),
            _buildInputRow("Contact Person", _suppContactController),
            _buildInputRow("Phone Number", _suppPhoneController),
            _buildInputRow("Email", _suppEmailController),
            _buildInputRow("Address", _suppAddressController, maxLines: 3),
            _buildInputRow("City/State", _suppCityController),
            _buildInputRow("GST Number / Tax ID", _suppGstController),
            _buildDropdownRow(
              "Status",
              ["Active", "Inactive"],
              _suppStatus,
              (val) => setState(() => _suppStatus = val!),
            ),
          ],
        );
      case "User":
        return Column(
          children: [
            _buildInputRow("User ID / Username", _userUsernameController),
            _buildInputRow(
              "Password",
              _userPasswordController,
              obscureText: true,
            ),
            _buildInputRow("Full Name", _userFullNameController),
            _buildDropdownRow(
              "Role",
              ["Admin", "Supervisor", "Operator", "Viewer"],
              _userRole,
              (val) => setState(() => _userRole = val!),
            ),
            _buildInputRow("Email", _userEmailController),
            _buildInputRow("Phone Number", _userPhoneController),
            _buildInputRow("Assigned Branch", _userBranchController),
            _buildDropdownRow(
              "Status",
              ["Active", "Inactive"],
              _userStatus,
              (val) => setState(() => _userStatus = val!),
            ),
          ],
        );
      case "Driver":
        return Column(
          children: [
            _buildInputRow("Driver ID", _driverIdController),
            _buildInputRow("Driver Name", _driverNameController),
            _buildInputRow("License Number", _driverLicenseController),
            _buildInputRow("Contact Number", _driverContactController),
            _buildInputRow("Address", _driverAddressController, maxLines: 2),
            _buildInputRow(
              "Associated Company/Owner",
              _driverCompanyController,
            ),
            _buildDropdownRow(
              "Status",
              ["Active", "Inactive"],
              _driverStatus,
              (val) => setState(() => _driverStatus = val!),
            ),
          ],
        );
      case "Location":
        return Column(
          children: [
            _buildInputRow("Branch Code", _locBranchCodeController),
            _buildInputRow("Branch Name", _locBranchNameController),
            _buildInputRow("Address", _locAddressController, maxLines: 2),
            _buildInputRow(
              "Weighbridge Capacity",
              _locWeighbridgeCapacityController,
              isNumber: true,
            ),
            _buildInputRow("Contact Person", _locContactPersonController),
            _buildDropdownRow(
              "Status",
              ["Active", "Inactive"],
              _locStatus,
              (val) => setState(() => _locStatus = val!),
            ),
          ],
        );
      case "Vehicle Type":
        return Column(
          children: [
            _buildInputRow("Type Code", _typeCodeController),
            _buildInputRow("Type Name", _typeNameController),
            _buildInputRow(
              "Average Tare Weight",
              _typeAvgTareController,
              isNumber: true,
            ),
            _buildInputRow("Description", _typeDescController, maxLines: 2),
          ],
        );
      case "Transporter":
        return Column(
          children: [
            _buildInputRow("Transporter Code", _transCodeController),
            _buildInputRow("Transporter Name", _transNameController),
            _buildInputRow("Contact Person", _transContactController),
            _buildInputRow("Phone/Email", _transPhoneEmailController),
            _buildInputRow("Address", _transAddressController, maxLines: 2),
            _buildInputRow("GST Number", _transGstController),
            _buildDropdownRow(
              "Status",
              ["Active", "Inactive"],
              _transStatus,
              (val) => setState(() => _transStatus = val!),
            ),
          ],
        );
      case "Company Settings":
        return Column(
          children: [
            _buildInputRow("Company Name", _compNameController),
            _buildInputRow("Address", _compAddressController, maxLines: 3),
            _buildInputRow("Phone/Email", _compPhoneEmailController),
            _buildInputRow("GST Number", _compGstController),
            _buildInputRow(
              "Weighbridge Capacity",
              _compCapacityController,
              isNumber: true,
            ),
            _buildInputRow("Ticket Prefix/Format", _compTicketPrefixController),
            _buildInputRow("Financial Year Start", _compFinYearController),
          ],
        );
      case "Ticket Config":
        return Column(
          children: [
            _buildInputRow("Header Text", _ticketHeaderController, maxLines: 2),
            _buildInputRow("Footer Text", _ticketFooterController, maxLines: 2),
            _buildInputRow(
              "Number of Copies",
              _ticketCopiesController,
              isNumber: true,
            ),
            _buildDropdownRow(
              "Barcode/QR Code",
              ["Enabled", "Disabled"],
              _ticketBarcode,
              (val) => setState(() => _ticketBarcode = val!),
            ),
          ],
        );
      case "Weighbridge":
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Port Selection
            Row(
              children: [
                Expanded(
                  child: _buildDropdownRow(
                    "Port",
                    _availablePorts,
                    _wbPortName,
                    (val) => setState(() => _wbPortName = val ?? ""),
                  ),
                ),
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(
                    top: 24,
                  ), // Align with dropdown
                  child: IconButton(
                    icon: const Icon(Icons.refresh),
                    tooltip: "Reload Ports",
                    onPressed: _loadSerialSettings,
                  ),
                ),
              ],
            ),
            // Baud Rate
            _buildDropdownRowInt(
              "Baud Rate",
              [1200, 2400, 4800, 9600, 19200, 38400, 57600, 115200],
              _wbBaudRate,
              (val) => setState(() => _wbBaudRate = val!),
            ),
            // Data Bits
            _buildDropdownRowInt(
              "Data Bits",
              [7, 8],
              _wbDataBits,
              (val) => setState(() => _wbDataBits = val!),
            ),
            // Parity
            _buildDropdownRowIntFormatted(
              "Parity",
              {0: "None", 1: "Odd", 2: "Even"},
              _wbParity,
              (val) => setState(() => _wbParity = val!),
            ),
            // Stop Bits
            _buildDropdownRowInt(
              "Stop Bits",
              [1, 2],
              _wbStopBits,
              (val) => setState(() => _wbStopBits = val!),
            ),
            // Flow Control / Handshake
            _buildDropdownRowIntFormatted(
              "Handshake (Flow Control)",
              {0: "None", 1: "RTS/CTS", 2: "XON/XOFF", 3: "DTR/DSR"},
              _wbFlowControl,
              (val) => setState(() => _wbFlowControl = val!),
            ),

            const SizedBox(height: 24),
            Center(
              child: ElevatedButton.icon(
                onPressed: _testConnection,
                icon: const Icon(Icons.compare_arrows),
                label: const Text("Test Connection"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.black,
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ],
        );
      default:
        return const Text("Select an item from the sidebar");
    }
  }

  Widget _buildInputRow(
    String label,
    TextEditingController controller, {
    int maxLines = 1,
    bool obscureText = false,
    bool isNumber = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            maxLines: maxLines,
            obscureText: obscureText,
            keyboardType: isNumber ? TextInputType.number : TextInputType.text,
            style: const TextStyle(fontSize: 14),
            decoration: InputDecoration(
              isDense: true,
              filled: true,
              fillColor: AppColors.veryLightGrey,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownRow(
    String label,
    List<String> items,
    String value,
    ValueChanged<String?> onChanged,
  ) {
    // Ensure value is in items, if not, default to first or empty
    String currentValue = value;
    if (items.isNotEmpty && !items.contains(value)) {
      if (value.isEmpty) {
        currentValue = items.first;
        // Defer state update to next frame if needed, or just display visually
      } else {
        // If value is set but not in list (e.g. disconnected device), maybe add it temporarily?
        // For now just handle gracefully
        items = [...items, value];
      }
    } else if (items.isEmpty) {
      items = [""];
      currentValue = "";
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.veryLightGrey,
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: currentValue,
                items: items
                    .map(
                      (e) => DropdownMenuItem(
                        value: e,
                        child: Text(e, style: const TextStyle(fontSize: 14)),
                      ),
                    )
                    .toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownRowInt(
    String label,
    List<int> items,
    int value,
    ValueChanged<int?> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.veryLightGrey,
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<int>(
                isExpanded: true,
                value: value,
                items: items
                    .map(
                      (e) => DropdownMenuItem(
                        value: e,
                        child: Text(
                          e.toString(),
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownRowIntFormatted(
    String label,
    Map<int, String> items,
    int value,
    ValueChanged<int?> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.veryLightGrey,
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<int>(
                isExpanded: true,
                value: value,
                items: items.entries
                    .map(
                      (e) => DropdownMenuItem(
                        value: e.key,
                        child: Text(
                          e.value,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem(String title) {
    final bool isSelected = _selectedItem == title;
    final String initial = title.isNotEmpty ? title[0] : "";

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            setState(() {
              _selectedItem = title;
              _resetForm(); // Reset to list view when changing category
            });
          },
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.veryLightGrey : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF1F2937)
                        : AppColors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected
                          ? Colors.transparent
                          : AppColors.veryLightGrey,
                    ),
                  ),
                  child: Text(
                    initial,
                    style: TextStyle(
                      color: isSelected ? AppColors.white : AppColors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: isSelected ? AppColors.black : AppColors.grey,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _testConnection() async {
    final service = WeighbridgeService();
    final settings = SerialSettings(
      portName: _wbPortName,
      baudRate: _wbBaudRate,
      dataBits: _wbDataBits,
      parity: _wbParity,
      stopBits: _wbStopBits,
      flowControl: _wbFlowControl,
    );

    try {
      if (_wbPortName.isEmpty) throw Exception("Please select a port");

      await service.connect(settings);

      if (!mounted) return;

      await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Test Connection"),
          content: SizedBox(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Connection established. Listening for data..."),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black12,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  height: 200,
                  width: double.maxFinite,
                  child: StreamBuilder<String>(
                    stream: service.rawStream,
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        // Keep last 500 chars roughly or just append
                        final data = snapshot.data ?? "";
                        return SingleChildScrollView(
                          reverse: true,
                          child: Text(
                            data,
                            style: const TextStyle(
                              fontFamily: 'Courier',
                              fontSize: 12,
                            ),
                          ),
                        );
                      }
                      return const Center(child: Text("Waiting for data..."));
                    },
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Parsed Weight:",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                StreamBuilder<double>(
                  stream: service.weightStream,
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return Text(
                        "${snapshot.data} kg",
                        style: const TextStyle(
                          fontSize: 24,
                          color: AppColors.black,
                        ),
                      );
                    }
                    return const Text("Waiting for valid weight format...");
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("Close"),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Connection failed: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      await service.disconnect();
    }
  }
}
