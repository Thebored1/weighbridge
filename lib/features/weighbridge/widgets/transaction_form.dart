import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:drift/drift.dart' as drift;
import 'package:google_fonts/google_fonts.dart';
import 'package:camera/camera.dart';
import 'package:path_provider/path_provider.dart';

import 'dart:io';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/database/database_provider.dart';
import '../../../../core/database/database.dart' as db;
import '../../../../core/services/ticket_service.dart';
import '../../../../core/auth/auth_service.dart';
import '../../../../widgets/camera_view.dart';
import '../services/weighbridge_service.dart';
import '../models/serial_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TransactionForm extends StatefulWidget {
  final db.WeighbridgeTransaction? selectedTransaction;
  final VoidCallback? onTransactionSaved;
  final VoidCallback? onNewPressed;

  const TransactionForm({
    super.key,
    this.selectedTransaction,
    this.onTransactionSaved,
    this.onNewPressed,
  });

  @override
  State<TransactionForm> createState() => _TransactionFormState();
}

class _TransactionFormState extends State<TransactionForm> {
  final _database = DatabaseProvider().database;
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _vehicleNoController = TextEditingController();
  final _companyNameController = TextEditingController();
  final _partyNameController = TextEditingController();
  // _driverNameController removed in favor of dropdown logic, but we might want to keep it if we allow free text?
  // User asked for dropdown. Let's strictly use dropdown.
  final _materialNameController = TextEditingController();
  final _loadingPlaceController = TextEditingController();
  final _unloadingPlaceController = TextEditingController();
  final _grossWeightController = TextEditingController();
  final _tareWeightController = TextEditingController();
  final _remarksController = TextEditingController();

  String _weighbridgeNo = "WB-01";
  String _ticketNumber = "";
  DateTime _ticketDate = DateTime.now();
  DateTime? _grossWeightTime;
  DateTime? _tareWeightTime;
  bool _isSaving = false;
  bool _isLoading = true;
  String? _loadError;
  double _currentLiveWeight = 0.0;
  String _captureMode = 'TARE'; // 'GROSS' or 'TARE'

  // Weighbridge Service
  final WeighbridgeService _weighbridgeService = WeighbridgeService();
  bool _isWeighbridgeConnected = false;

  // Camera
  List<CameraDescription> _cameras = [];
  CameraDescription? _firstCamera;
  final GlobalKey<CameraViewState> _cameraKey = GlobalKey();

  // Master Data Lists
  List<db.Vehicle> _vehicles = [];
  List<db.Weighbridge> _weighbridges = [];
  List<db.Supplier> _suppliers = [];
  List<db.Customer> _customers = [];
  List<db.Material> _materials = [];
  List<db.Location> _locations = [];
  List<db.VehicleType> _vehicleTypes = [];

  List<db.Transporter> _transporters = [];
  List<db.Driver> _drivers = [];

  // Dropdown Selections
  db.Vehicle? _selectedVehicle;
  db.Weighbridge? _selectedWeighbridge;
  db.Material? _selectedMaterial;
  db.Customer? _selectedCustomer;
  db.Supplier? _selectedSupplier;
  db.Location? _selectedLoading;
  db.Location? _selectedUnloading;

  db.Transporter? _selectedTransporter;
  db.Driver? _selectedDriver;

  @override
  void didUpdateWidget(TransactionForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedTransaction != oldWidget.selectedTransaction) {
      if (widget.selectedTransaction != null) {
        _loadTransaction(widget.selectedTransaction!);
      } else {
        _clearForm();
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _initializeForm();

    _grossWeightController.addListener(() {
      setState(() {});
    });
    _tareWeightController.addListener(() {
      setState(() {});
    });

    _connectToWeighbridge();
  }

  Future<void> _connectToWeighbridge() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final portName = prefs.getString('wb_port') ?? "";
      final baudRate = prefs.getInt('wb_baud') ?? 9600;
      final dataBits = prefs.getInt('wb_bits') ?? 8;
      final parity = prefs.getInt('wb_parity') ?? 0;
      final stopBits = prefs.getInt('wb_stop') ?? 1;
      final flowControl = prefs.getInt('wb_flow') ?? 0;

      if (portName.isNotEmpty) {
        final settings = SerialSettings(
          portName: portName,
          baudRate: baudRate,
          dataBits: dataBits,
          parity: parity,
          stopBits: stopBits,
          flowControl: flowControl,
        );

        await _weighbridgeService.connect(settings);

        _weighbridgeService.weightStream.listen(
          (weight) {
            if (mounted) {
              setState(() {
                _currentLiveWeight = weight;
                _isWeighbridgeConnected = true;
              });
            }
          },
          onError: (e) {
            print("Weighbridge stream error: $e");
            if (mounted) setState(() => _isWeighbridgeConnected = false);
          },
        );

        setState(() => _isWeighbridgeConnected = true);
      }
    } catch (e) {
      print("Failed to connect to weighbridge: $e");
      if (mounted) setState(() => _isWeighbridgeConnected = false);
    }
  }

  Future<void> _initializeForm() async {
    try {
      setState(() {
        _isLoading = true;
        _loadError = null;
      });

      // Fetch Master Data
      final vehicles = await _database.vehicleDao.getAllVehicles();
      final weighbridges = await _database.weighbridgeDao.getAllWeighbridges();
      final materials = await _database.materialDao.getAllMaterials();
      final customers = await _database.customerDao.getAllCustomers();
      final suppliers = await _database.supplierDao.getAllSuppliers();
      final locations = await _database.locationDao.getActiveLocations();

      final vehicleTypes = await _database.vehicleTypeDao.getAllVehicleTypes();
      final transporters = await _database.transporterDao.getAllTransporters();
      final drivers = await _database.driverDao.getAllDrivers();

      // Initialize Camera
      try {
        _cameras = await availableCameras();
        if (_cameras.isNotEmpty) {
          _firstCamera = _cameras.first;
        }
      } catch (e) {
        print("Error checking cameras: $e");
      }

      if (mounted) {
        setState(() {
          _vehicles = vehicles;
          _weighbridges = weighbridges;
          _materials = materials;
          _customers = customers;
          _suppliers = suppliers;
          _locations = locations;
          _vehicleTypes = vehicleTypes;

          _transporters = transporters;
          _drivers = drivers;
        });
      }

      if (widget.selectedTransaction != null) {
        _loadTransaction(widget.selectedTransaction!);
      } else {
        await _generateNewTicketNumber();
      }

      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _loadError = e.toString();
      });
      print('Error initializing form: $e');
    }
  }

  void _loadTransaction(db.WeighbridgeTransaction transaction) {
    setState(() {
      _ticketNumber = transaction.ticketNumber;
      _ticketDate = transaction.ticketDate;
      _vehicleNoController.text = transaction.vehicleNumber ?? '';
      _weighbridgeNo = transaction.weighbridgeNo ?? 'WB-01';
      _companyNameController.text = transaction.companyName ?? '';
      _partyNameController.text = transaction.partyName ?? '';

      // Driver handled via _selectedDriver below
      // Owner removed
      _materialNameController.text = transaction.materialName ?? '';
      _loadingPlaceController.text = transaction.loadingPlace ?? '';
      _unloadingPlaceController.text = transaction.unloadingPlace ?? '';
      _grossWeightController.text = transaction.grossWeight?.toString() ?? '';
      _tareWeightController.text = transaction.tareWeight?.toString() ?? '';
      _remarksController.text = transaction.remarks ?? '';
      _grossWeightTime = transaction.grossWeightTime;
      _tareWeightTime = transaction.tareWeightTime;

      _tareWeightTime = transaction.tareWeightTime;

      // Match Dropdown objects
      try {
        _selectedVehicle = _vehicles.firstWhere(
          (v) => v.registrationNumber == transaction.vehicleNumber,
        );
      } catch (_) {
        _selectedVehicle = null;
      }

      try {
        _selectedSupplier = _suppliers.firstWhere(
          (s) => s.supplierName == transaction.companyName,
        );
      } catch (_) {
        _selectedSupplier = null;
      }

      try {
        _selectedCustomer = _customers.firstWhere(
          (c) => c.customerName == transaction.partyName,
        );
      } catch (_) {
        _selectedCustomer = null;
      }

      try {
        _selectedMaterial = _materials.firstWhere(
          (m) => m.materialName == transaction.materialName,
        );
      } catch (_) {
        _selectedMaterial = null;
      }

      try {
        _selectedLoading = _locations.firstWhere(
          (l) => l.branchName == transaction.loadingPlace,
        );
      } catch (_) {
        _selectedLoading = null;
      }

      try {
        _selectedUnloading = _locations.firstWhere(
          (l) => l.branchName == transaction.unloadingPlace,
        );
      } catch (_) {
        _selectedUnloading = null;
      }

      try {
        _selectedTransporter = _transporters.firstWhere(
          (t) => t.id == transaction.transporterId,
        );
      } catch (_) {
        _selectedTransporter = null;
      }

      try {
        _selectedDriver = _drivers.firstWhere(
          (d) => d.driverName == transaction.driverName,
        );
      } catch (_) {
        _selectedDriver = null;
      }

      // Determine correct capture mode
      if (transaction.grossWeight == null) {
        _captureMode = 'GROSS';
      } else {
        _captureMode = 'TARE';
      }

      // Determine which image to show - Logic removed as Live Camera is now enforced
    });
  }

  Future<void> _generateNewTicketNumber() async {
    try {
      // Get all transactions and find the highest ticket number
      final transactions = await _database.transactionDao.getAllTransactions();

      int nextNumber = 1;
      if (transactions.isNotEmpty) {
        // Extract numbers from ticket numbers (assuming format like "TKT-1001", "706555", etc.)
        for (var transaction in transactions) {
          final ticketNum = transaction.ticketNumber;
          // Try to extract numeric part
          final numericPart = ticketNum.replaceAll(RegExp(r'[^0-9]'), '');
          if (numericPart.isNotEmpty) {
            final num = int.tryParse(numericPart) ?? 0;
            if (num >= nextNumber) {
              nextNumber = num + 1;
            }
          }
        }
      }

      setState(() {
        _ticketNumber = "TKT-$nextNumber";
      });
    } catch (e) {
      // Fallback to timestamp-based number if there's an error
      setState(() {
        _ticketNumber = DateTime.now().millisecondsSinceEpoch
            .toString()
            .substring(7);
      });
    }
  }

  Future<void> _saveTransaction() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final grossWeight = double.tryParse(_grossWeightController.text);
      final tareWeight = double.tryParse(_tareWeightController.text);

      // Auto-create vehicle if new
      if (_vehicleNoController.text.isNotEmpty &&
          widget.selectedTransaction == null) {
        // Only on new transaction creation or if logic permits
        final inputRegNo = _vehicleNoController.text.trim().toUpperCase();
        // Check if selected matches input
        if (_selectedVehicle == null ||
            _selectedVehicle!.registrationNumber != inputRegNo) {
          // Lookup in DB
          final existing = await _database.vehicleDao
              .getVehicleByRegistrationNumber(inputRegNo);
          if (existing != null) {
            _selectedVehicle = existing;
          } else {
            // Create new
            final newId = await _database.vehicleDao.createVehicle(
              db.VehiclesCompanion(
                registrationNumber: drift.Value(inputRegNo),
                isActive: const drift.Value(true),
              ),
            );
            _selectedVehicle = await _database.vehicleDao.getVehicleById(newId);
          }
        }
      }

      // Capture Image
      String? capturedImagePath;
      try {
        if (_cameraKey.currentState != null &&
            _cameraKey.currentState!.controller != null &&
            _cameraKey.currentState!.controller!.value.isInitialized) {
          final imageXFile = await _cameraKey.currentState!.controller!
              .takePicture();

          // Save to permanent location
          final dbFolder = await getApplicationDocumentsDirectory();
          final fileName = 'img_${DateTime.now().millisecondsSinceEpoch}.jpg';
          final savedImage = await File(
            imageXFile.path,
          ).copy('${dbFolder.path}/$fileName');
          capturedImagePath = savedImage.path;
        }
      } catch (e) {
        print("Error capturing image: $e");
      }

      int? transactionId;
      bool isCompleted = false;

      if (widget.selectedTransaction == null) {
        // Create new transaction
        final companion = db.WeighbridgeTransactionsCompanion(
          ticketNumber: drift.Value(_ticketNumber),
          ticketDate: drift.Value(_ticketDate),
          vehicleNumber: drift.Value(
            _selectedVehicle?.registrationNumber ?? _vehicleNoController.text,
          ),
          weighbridgeNo: drift.Value(_weighbridgeNo),
          companyName: drift.Value(
            _selectedSupplier?.supplierName ?? _companyNameController.text,
          ),
          partyName: drift.Value(
            _selectedCustomer?.customerName ?? _partyNameController.text,
          ),
          owner: drift.Value(null),
          driverName: drift.Value(_selectedDriver?.driverName),
          transporterId: drift.Value(_selectedTransporter?.id),
          materialName: drift.Value(
            _selectedMaterial?.materialName ?? _materialNameController.text,
          ),
          loadingPlace: drift.Value(
            _selectedLoading?.branchName ?? _loadingPlaceController.text,
          ),
          unloadingPlace: drift.Value(
            _selectedUnloading?.branchName ?? _unloadingPlaceController.text,
          ),
          grossWeight: drift.Value(grossWeight),
          grossWeightTime: drift.Value(
            grossWeight != null ? DateTime.now() : null,
          ),
          tareWeight: drift.Value(tareWeight),
          tareWeightTime: drift.Value(
            tareWeight != null ? DateTime.now() : null,
          ),
          grossWeightImage: drift.Value(
            grossWeight != null ? capturedImagePath : null,
          ),
          tareWeightImage: drift.Value(
            tareWeight != null ? capturedImagePath : null,
          ),
          remarks: drift.Value(_remarksController.text),
          status: drift.Value(_determineStatus(grossWeight, tareWeight)),
        );

        transactionId = await _database.transactionDao.createTransaction(
          companion,
        );
        if (grossWeight != null && tareWeight != null) isCompleted = true;
      } else {
        transactionId = widget.selectedTransaction!.id;
        // Update existing transaction
        if (grossWeight != null &&
            widget.selectedTransaction!.grossWeight == null) {
          await _database.transactionDao.updateGrossWeight(
            transactionId: transactionId,
            grossWeight: grossWeight,
            grossWeightTime: DateTime.now(),
            // grossWeightImage: capturedImagePath, // Need to implement update method in DAO if not present
          );
          if (capturedImagePath != null) {
            // Direct update for image as DAO might not have it yet
            await _database.customUpdate(
              'UPDATE weighbridge_transactions SET gross_weight_image = ? WHERE id = ?',
              variables: [
                drift.Variable.withString(capturedImagePath),
                drift.Variable.withInt(transactionId),
              ],
              updates: {_database.weighbridgeTransactions},
            );
          }
        } else if (tareWeight != null &&
            widget.selectedTransaction!.tareWeight == null) {
          await _database.transactionDao.updateTareWeightAndComplete(
            transactionId: transactionId,
            tareWeight: tareWeight,
            tareWeightTime: DateTime.now(),
          );
          if (capturedImagePath != null) {
            // Direct update for image
            await _database.customUpdate(
              'UPDATE weighbridge_transactions SET tare_weight_image = ? WHERE id = ?',
              variables: [
                drift.Variable.withString(capturedImagePath),
                drift.Variable.withInt(transactionId),
              ],
              updates: {_database.weighbridgeTransactions},
            );
          }
          isCompleted = true;
        }
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Transaction saved successfully')),
        );

        if (isCompleted) {
          final tx = await _database.transactionDao.getTransactionById(
            transactionId,
          );
          if (tx != null) {
            await TicketService().printTicket(tx);
          }
        }

        _clearForm();
        if (widget.onTransactionSaved != null) {
          widget.onTransactionSaved!();
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error saving transaction: $e')));
      }
    } finally {
      setState(() => _isSaving = false);
    }
  }

  Future<void> _captureWeight() async {
    // Determine which field to fill based on mode
    if (widget.selectedTransaction != null &&
        widget.selectedTransaction!.status == 'COMPLETED') {
      return;
    }

    final targetController = _captureMode == 'GROSS'
        ? _grossWeightController
        : _tareWeightController;

    // Strict non-overwrite policy
    if (targetController.text.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "${_captureMode == 'GROSS' ? 'Gross' : 'Tare'} weight already captured.",
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      setState(() {
        final weightStr = _currentLiveWeight.toStringAsFixed(0);
        targetController.text = weightStr;
      });
    } catch (e) {
      print('Error capturing weight: $e');
    }
  }

  String _determineStatus(double? grossWeight, double? tareWeight) {
    if (grossWeight != null && tareWeight != null) {
      return 'COMPLETED';
    } else if (grossWeight != null) {
      return 'PENDING_TARE';
    } else {
      return 'PENDING_GROSS';
    }
  }

  void _clearForm() {
    setState(() {
      _selectedVehicle = null;
      _selectedWeighbridge = null;
      _selectedMaterial = null;
      _selectedCustomer = null;
      _selectedSupplier = null; // Retained as it's used in _saveTransaction
      _selectedLoading = null; // Retained as it's used in _saveTransaction
      _selectedUnloading = null;

      _selectedTransporter = null;
      _selectedDriver = null;

      _vehicleNoController.clear();
      // _companyNameController.clear(); // Removed as per instruction
      _partyNameController.clear();
      // _driverNameController removed
      // _ownerController removed
      _materialNameController.clear();
      _loadingPlaceController.clear();
      _unloadingPlaceController.clear();
      _grossWeightController.clear();
      _tareWeightController.clear();
      _remarksController.clear();
      _grossWeightTime = null;
      _tareWeightTime = null;
      _weighbridgeNo = "WB-01"; // Reset to default
      _weighbridgeNo = "WB-01"; // Reset to default
      _captureMode = 'TARE';
    });
    _generateNewTicketNumber();
  }

  @override
  void dispose() {
    _vehicleNoController.dispose();
    _companyNameController.dispose();
    _partyNameController.dispose();

    // _driverNameController removed
    // _ownerController removed
    _materialNameController.dispose();
    _loadingPlaceController.dispose();
    _unloadingPlaceController.dispose();
    _grossWeightController.dispose();
    _tareWeightController.dispose();
    _remarksController.dispose();
    _weighbridgeService.disconnect();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.veryLightGrey,
        borderRadius: BorderRadius.circular(16),
      ),
      child: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, color: Colors.red, size: 48),
                  const SizedBox(height: 16),
                  Text('Error loading form: $_loadError'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _initializeForm,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            )
          : Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    runSpacing: 16,
                    children: [
                      Row(
                        children: [
                          const Text(
                            "Enter Details",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppColors.black,
                            ),
                          ),
                          const SizedBox(width: 8),
                          // Connection Status Indicator
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _isWeighbridgeConnected
                                  ? Colors.green
                                  : Colors.red,
                            ),
                            child: Tooltip(
                              message: _isWeighbridgeConnected
                                  ? "Weighbridge Connected"
                                  : "Weighbridge Disconnected",
                              child: const SizedBox(),
                            ),
                          ),
                          const SizedBox(width: 16),
                          // Gross / Tare Toggle
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _buildModeButton("Tare", "TARE"),
                                _buildModeButton("Gross", "GROSS"),
                              ],
                            ),
                          ),
                        ],
                      ),
                      // Right Side Actions
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (_isSaving)
                            const Padding(
                              padding: EdgeInsets.only(right: 16),
                              child: SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            ),
                          ElevatedButton.icon(
                            onPressed: _isSaving ? null : _saveTransaction,
                            icon: const Icon(Icons.save, size: 18),
                            label: const Text("Save"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.black,
                              foregroundColor: AppColors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          OutlinedButton.icon(
                            onPressed: _isSaving
                                ? null
                                : () {
                                    widget.onNewPressed?.call();
                                    _clearForm();
                                  },
                            icon: const Icon(Icons.refresh, size: 18),
                            label: const Text("New"),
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
                    ],
                  ),
                  const SizedBox(height: 24),

                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth > 1100;

                      if (isWide) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Form Fields (Left)
                            Expanded(
                              flex: 3,
                              child: Column(
                                children: [
                                  _buildVehicleAutocompleteRow(),
                                  _buildDropdownSearchRow<db.Weighbridge>(
                                    "Weighbridge No.",
                                    _weighbridges,
                                    _selectedWeighbridge,
                                    (w) => w.weighbridgeName,
                                    (val) {
                                      setState(() {
                                        _selectedWeighbridge = val;
                                        _weighbridgeNo =
                                            val?.weighbridgeId ?? "";
                                      });
                                    },
                                  ),
                                  _buildDropdownSearchRow<db.Supplier>(
                                    "Company Name",
                                    _suppliers,
                                    _selectedSupplier,
                                    (s) => s.supplierName,
                                    (val) {
                                      setState(() {
                                        _selectedSupplier = val;
                                        _companyNameController.text =
                                            val?.supplierName ?? "";
                                      });
                                    },
                                    label: "Supplier / Company",
                                    onAddPressed: _showAddSupplierDialog,
                                  ),
                                  _buildDropdownSearchRow<db.Customer>(
                                    "Party Name",
                                    _customers,
                                    _selectedCustomer,
                                    (c) => c.customerName,
                                    (val) {
                                      setState(() {
                                        _selectedCustomer = val;
                                        _partyNameController.text =
                                            val?.customerName ?? "";
                                      });
                                    },
                                    label: "Customer / Party",
                                    onAddPressed: _showAddCustomerDialog,
                                  ),
                                  _buildDropdownSearchRow<db.Transporter>(
                                    "Transporter Name",
                                    _transporters,
                                    _selectedTransporter,
                                    (t) => t.transporterName,
                                    (val) {
                                      setState(() {
                                        _selectedTransporter = val;
                                      });
                                    },
                                    onAddPressed: _showAddTransporterDialog,
                                  ),

                                  _buildDropdownSearchRow<db.Driver>(
                                    "Driver Name",
                                    _drivers,
                                    _selectedDriver,
                                    (d) => d.driverName,
                                    (val) {
                                      setState(() {
                                        _selectedDriver = val;
                                      });
                                    },
                                    onAddPressed: _showAddDriverDialog,
                                  ),
                                  // Owner field removed
                                  _buildDropdownSearchRow<db.Material>(
                                    "Material Name",
                                    _materials,
                                    _selectedMaterial,
                                    (m) => m.materialName,
                                    (val) {
                                      setState(() {
                                        _selectedMaterial = val;
                                        _materialNameController.text =
                                            val?.materialName ?? "";
                                      });
                                    },
                                    onAddPressed: _showAddMaterialDialog,
                                  ),
                                  _buildDropdownSearchRow<db.Location>(
                                    "Loading Place",
                                    _locations,
                                    _selectedLoading,
                                    (l) => l.branchName,
                                    (val) {
                                      setState(() {
                                        _selectedLoading = val;
                                        _loadingPlaceController.text =
                                            val?.branchName ?? "";
                                      });
                                    },
                                    onAddPressed: _showAddLocationDialog,
                                  ),
                                  _buildDropdownSearchRow<db.Location>(
                                    "Unloading Place",
                                    _locations,
                                    _selectedUnloading,
                                    (l) => l.branchName,
                                    (val) {
                                      setState(() {
                                        _selectedUnloading = val;
                                        _unloadingPlaceController.text =
                                            val?.branchName ?? "";
                                      });
                                    },
                                    onAddPressed: _showAddLocationDialog,
                                  ),
                                  _buildInputRow(
                                    "Tare Weight",
                                    _tareWeightController,
                                    required: true,
                                    isNumber: true,
                                    onCapture: () {
                                      if (widget.selectedTransaction != null &&
                                          widget
                                                  .selectedTransaction!
                                                  .tareWeight !=
                                              null) {
                                        return; // Already set
                                      }
                                      setState(() {
                                        _tareWeightController.text =
                                            _currentLiveWeight.toStringAsFixed(
                                              0,
                                            );
                                      });
                                    },
                                  ),
                                  _buildReadOnlyRow(
                                    "Tare Weight Time:",
                                    _tareWeightTime != null
                                        ? DateFormat(
                                            'dd/MM/yyyy HH:mm',
                                          ).format(_tareWeightTime!)
                                        : "-",
                                  ),
                                  _buildInputRow(
                                    "Gross Weight",
                                    _grossWeightController,
                                    isNumber: true,
                                    onCapture: () {
                                      if (widget.selectedTransaction != null &&
                                          widget
                                                  .selectedTransaction!
                                                  .grossWeight !=
                                              null) {
                                        return; // Already set
                                      }
                                      setState(() {
                                        _grossWeightController.text =
                                            _currentLiveWeight.toStringAsFixed(
                                              0,
                                            );
                                      });
                                    },
                                  ),
                                  _buildReadOnlyRow(
                                    "Gross Weight Time:",
                                    _grossWeightTime != null
                                        ? DateFormat(
                                            'dd/MM/yyyy HH:mm',
                                          ).format(_grossWeightTime!)
                                        : "-",
                                  ),
                                  _buildInputRow(
                                    "Remarks",
                                    _remarksController,
                                    maxLines: 3,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 32),
                            // Info Panel (Right)
                            Expanded(
                              flex: 2,
                              child: Column(
                                children: [
                                  _buildLiveWeightBox(),
                                  const SizedBox(height: 16),
                                  _buildInfoBar(),
                                  const SizedBox(height: 16),
                                  _buildCameraSection(),
                                ],
                              ),
                            ),
                          ],
                        );
                      } else {
                        // Mobile / Narrow - Stack them
                        return Column(
                          children: [
                            // Info Panel moved to top for better visibility on mobile?
                            // Or kept at bottom? Usually main form is first.
                            // Let's keep Live Weight at top as it is critical.
                            _buildLiveWeightBox(),
                            const SizedBox(height: 16),
                            _buildInfoBar(),
                            const SizedBox(height: 16),
                            _buildCameraSection(),
                            const SizedBox(height: 24),
                            // Form Fields
                            Column(
                              children: [
                                _buildVehicleAutocompleteRow(),
                                _buildDropdownSearchRow<db.Weighbridge>(
                                  "Weighbridge No.",
                                  _weighbridges,
                                  _selectedWeighbridge,
                                  (w) => w.weighbridgeName,
                                  (val) {
                                    setState(() {
                                      _selectedWeighbridge = val;
                                      _weighbridgeNo = val?.weighbridgeId ?? "";
                                    });
                                  },
                                ),
                                _buildDropdownSearchRow<db.Supplier>(
                                  "Company Name",
                                  _suppliers,
                                  _selectedSupplier,
                                  (s) => s.supplierName,
                                  (val) {
                                    setState(() {
                                      _selectedSupplier = val;
                                      _companyNameController.text =
                                          val?.supplierName ?? "";
                                    });
                                  },
                                  label: "Supplier / Company",
                                  onAddPressed: _showAddSupplierDialog,
                                ),
                                _buildDropdownSearchRow<db.Customer>(
                                  "Party Name",
                                  _customers,
                                  _selectedCustomer,
                                  (c) => c.customerName,
                                  (val) {
                                    setState(() {
                                      _selectedCustomer = val;
                                      _partyNameController.text =
                                          val?.customerName ?? "";
                                    });
                                  },
                                  label: "Customer / Party",
                                  onAddPressed: _showAddCustomerDialog,
                                ),
                                // Owner field removed
                                _buildDropdownSearchRow<db.Material>(
                                  "Material Name",
                                  _materials,
                                  _selectedMaterial,
                                  (m) => m.materialName,
                                  (val) {
                                    setState(() {
                                      _selectedMaterial = val;
                                      _materialNameController.text =
                                          val?.materialName ?? "";
                                    });
                                  },
                                  onAddPressed: _showAddMaterialDialog,
                                ),
                                _buildDropdownSearchRow<db.Location>(
                                  "Loading Place",
                                  _locations,
                                  _selectedLoading,
                                  (l) => l.branchName,
                                  (val) {
                                    setState(() {
                                      _selectedLoading = val;
                                      _loadingPlaceController.text =
                                          val?.branchName ?? "";
                                    });
                                  },
                                  onAddPressed: _showAddLocationDialog,
                                ),
                                _buildDropdownSearchRow<db.Location>(
                                  "Unloading Place",
                                  _locations,
                                  _selectedUnloading,
                                  (l) => l.branchName,
                                  (val) {
                                    setState(() {
                                      _selectedUnloading = val;
                                      _unloadingPlaceController.text =
                                          val?.branchName ?? "";
                                    });
                                  },
                                  onAddPressed: _showAddLocationDialog,
                                ),
                                _buildInputRow(
                                  "Tare Weight",
                                  _tareWeightController,
                                  required: true,
                                  isNumber: true,
                                  onCapture: () {
                                    if (widget.selectedTransaction != null &&
                                        widget
                                                .selectedTransaction!
                                                .tareWeight !=
                                            null) {
                                      return; // Already set
                                    }
                                    setState(() {
                                      _tareWeightController.text =
                                          _currentLiveWeight.toStringAsFixed(0);
                                    });
                                  },
                                ),
                                _buildReadOnlyRow(
                                  "Tare Weight Time:",
                                  _tareWeightTime != null
                                      ? DateFormat(
                                          'dd/MM/yyyy HH:mm',
                                        ).format(_tareWeightTime!)
                                      : "-",
                                ),
                                _buildInputRow(
                                  "Gross Weight",
                                  _grossWeightController,
                                  isNumber: true,
                                  onCapture: () {
                                    if (widget.selectedTransaction != null &&
                                        widget
                                                .selectedTransaction!
                                                .grossWeight !=
                                            null) {
                                      return; // Already set
                                    }
                                    setState(() {
                                      _grossWeightController.text =
                                          _currentLiveWeight.toStringAsFixed(0);
                                    });
                                  },
                                ),
                                _buildReadOnlyRow(
                                  "Gross Weight Time:",
                                  _grossWeightTime != null
                                      ? DateFormat(
                                          'dd/MM/yyyy HH:mm',
                                        ).format(_grossWeightTime!)
                                      : "-",
                                ),
                                _buildInputRow(
                                  "Remarks",
                                  _remarksController,
                                  maxLines: 3,
                                ),
                              ],
                            ),
                          ],
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildLiveWeightBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      decoration: BoxDecoration(
        color: AppColors.black,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              "${_currentLiveWeight.toStringAsFixed(0)} KG",
              style: GoogleFonts.poppins(
                color: AppColors.white,
                fontWeight: FontWeight.w900,
                fontSize: 48,
                height: 1.0,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 16),
          ElevatedButton(
            onPressed:
                (widget.selectedTransaction != null &&
                    widget.selectedTransaction!.status == 'COMPLETED')
                ? null
                : _captureWeight,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.white,
              foregroundColor: AppColors.black,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              "Capture",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraSection() {
    // ALWAYS show live camera unless camera is missing.
    // User requested "this will be live always".
    // Captured images are viewed via buttons in InfoBar.

    if (_firstCamera == null) {
      return Container(
        height: MediaQuery.of(context).size.height * 0.36,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(
          child: Text("No Camera Found", style: TextStyle(color: Colors.white)),
        ),
      );
    }

    return Container(
      height: MediaQuery.of(context).size.height * 0.36,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: CameraView(
          camera: _firstCamera!,
          key: _cameraKey,
          onRetry: () {
            setState(() {});
          },
        ),
      ),
    );
  }

  Widget _buildInfoBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          _buildInfoBoxItem(
            "Ticket Date",
            DateFormat('dd/MM/yyyy').format(_ticketDate),
          ),
          const SizedBox(width: 32),
          _buildInfoBoxItem("Ticket/RST No.", _ticketNumber),
          const SizedBox(width: 32),
          _buildInfoBoxItem(
            "Vehicle No.",
            _vehicleNoController.text.isNotEmpty
                ? _vehicleNoController.text
                : "-",
          ),
          if (widget.selectedTransaction != null) ...[
            const Spacer(),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (widget.selectedTransaction!.grossWeightImage != null)
                  SizedBox(
                    height: 24,
                    child: TextButton.icon(
                      onPressed: () => _showImageDialog(
                        context,
                        widget.selectedTransaction!.grossWeightImage!,
                        "Gross Weight Image",
                      ),
                      icon: const Icon(Icons.image, size: 14),
                      label: const Text(
                        "Gross Image",
                        style: TextStyle(fontSize: 10),
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.black,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                    ),
                  ),
                if (widget.selectedTransaction!.tareWeightImage != null)
                  SizedBox(
                    height: 24,
                    child: TextButton.icon(
                      onPressed: () => _showImageDialog(
                        context,
                        widget.selectedTransaction!.tareWeightImage!,
                        "Tare Weight Image",
                      ),
                      icon: const Icon(Icons.image, size: 14),
                      label: const Text(
                        "Tare Image",
                        style: TextStyle(fontSize: 10),
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.black,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoBoxItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.grey,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  void _showImageDialog(BuildContext context, String imagePath, String title) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(24),
        child: Stack(
          alignment: Alignment.topRight,
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(16),
              constraints: const BoxConstraints(maxWidth: 800, maxHeight: 600),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Flexible(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.file(
                        File(imagePath),
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(child: Text("Image not found"));
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: AppColors.black,
                radius: 16,
                child: IconButton(
                  icon: const Icon(Icons.close, size: 16, color: Colors.white),
                  onPressed: () => Navigator.of(ctx).pop(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReadOnlyRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputRow(
    String label,
    TextEditingController controller, {
    int maxLines = 1,
    bool required = false,
    bool isNumber = false,
    VoidCallback? onCapture,
  }) {
    // Read-only logic...
    bool isReadOnly = false;
    if (widget.selectedTransaction != null) {
      if (label == "Gross Weight") {
        isReadOnly = widget.selectedTransaction!.grossWeight != null;
      } else if (label == "Tare Weight") {
        isReadOnly = widget.selectedTransaction!.tareWeight != null;
      } else if (label == "Remarks") {
        isReadOnly = false;
      } else {
        isReadOnly = true;
      }
    }

    // Disable capture if field is read-only
    final bool showCapture = onCapture != null && !isReadOnly;

    // Determine active state for highlighting
    bool isActiveField = false;
    if (label == "Gross Weight" && _captureMode == 'GROSS') {
      isActiveField = true;
    } else if (label == "Tare Weight" && _captureMode == 'TARE') {
      isActiveField = true;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color: isActiveField
                      ? AppColors.primaryOrange
                      : AppColors.black,
                ),
              ),
            ),
          ),
          Expanded(
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller,
                      maxLines: maxLines,
                      readOnly: isReadOnly,
                      keyboardType: isNumber
                          ? TextInputType.number
                          : TextInputType.text,
                      style: TextStyle(
                        fontSize: 14,
                        color: isReadOnly ? AppColors.grey : AppColors.black,
                      ),
                      validator: required
                          ? (value) {
                              if (value == null || value.isEmpty) {
                                return 'Required';
                              }
                              return null;
                            }
                          : null,
                      decoration: InputDecoration(
                        isDense: true,
                        filled: true,
                        fillColor: isReadOnly
                            ? AppColors.lightGrey.withOpacity(0.3)
                            : AppColors.white,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal:
                              10, // Matched with others (was 12 in input, 10 in dropdown)
                          vertical: 10, // Matched with others (was 8)
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            4,
                          ), // Matched (was 8)
                          borderSide: isActiveField
                              ? const BorderSide(
                                  color: AppColors.primaryOrange,
                                  width: 1.5,
                                )
                              : BorderSide.none, // Matched (was grey.shade300)
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            4,
                          ), // Matched (was 8)
                          borderSide: isActiveField
                              ? const BorderSide(
                                  color: AppColors.primaryOrange,
                                  width: 1.5,
                                )
                              : BorderSide.none, // Matched (was grey.shade300)
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: const BorderSide(
                            color: AppColors.primaryOrange,
                            width: 2.0,
                          ),
                        ),
                        errorStyle: const TextStyle(fontSize: 10),
                      ),
                    ),
                  ),
                  if (showCapture) ...[
                    const SizedBox(width: 8),
                    const SizedBox(width: 8),
                    AspectRatio(
                      aspectRatio: 1.0,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.file_download_outlined,
                            color: AppColors.primaryOrange,
                          ),
                          tooltip: "Capture Weight",
                          onPressed: onCapture,
                          style: IconButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          constraints: const BoxConstraints(),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownSearchRow<T>(
    String defaultLabel,
    List<T> items,
    T? selectedItem,
    String Function(T) itemLabel,
    Function(T?) onChanged, {
    String? label,
    bool required = false,
    VoidCallback? onAddPressed,
  }) {
    // If completing a transaction, master data is read-only
    final isReadOnly = widget.selectedTransaction != null;

    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Text(
                label ?? defaultLabel,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                ),
              ),
            ),
          ),
          Expanded(
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: IgnorePointer(
                      ignoring: isReadOnly,
                      child: DropdownButtonFormField<T>(
                        value: selectedItem,
                        isExpanded: true,
                        decoration: InputDecoration(
                          isDense: true,
                          filled: true,
                          fillColor: isReadOnly
                              ? AppColors.lightGrey.withOpacity(0.3)
                              : AppColors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(4),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: required
                            ? (value) {
                                if (value == null) {
                                  return 'Required';
                                }
                                return null;
                              }
                            : null,
                        items: items.map((item) {
                          return DropdownMenuItem<T>(
                            value: item,
                            child: Text(
                              itemLabel(item),
                              style: const TextStyle(fontSize: 14),
                              overflow: TextOverflow.ellipsis,
                            ),
                          );
                        }).toList(),
                        onChanged: isReadOnly ? null : onChanged,
                      ),
                    ),
                  ),
                  if (onAddPressed != null &&
                      AuthService().isAdmin &&
                      !isReadOnly) ...[
                    const SizedBox(width: 8),
                    AspectRatio(
                      aspectRatio: 1.0,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.add_circle_outline,
                            color: AppColors.primaryOrange,
                          ),
                          tooltip: "Create New",
                          onPressed: onAddPressed,
                          style: IconButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          constraints: const BoxConstraints(),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModeButton(String label, String value) {
    final isSelected = _captureMode == value;
    return GestureDetector(
      onTap: () {
        if (widget.selectedTransaction != null &&
            widget.selectedTransaction!.status == 'COMPLETED') {
          return;
        }
        setState(() {
          _captureMode = value;
        });
      },
      child: Container(
        margin: const EdgeInsets.all(
          4,
        ), // Add margin for spacing/border visibility
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          border: isSelected
              ? Border.all(color: AppColors.primaryOrange, width: 2)
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.black : AppColors.grey,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildVehicleAutocompleteRow() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Text(
                "Vehicle No.",
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                ),
              ),
            ),
          ),
          Expanded(
            child: RawAutocomplete<db.Vehicle>(
              textEditingController: _vehicleNoController,
              focusNode: FocusNode(),
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text.isEmpty) {
                  return const Iterable<db.Vehicle>.empty();
                }
                return _vehicles.where((db.Vehicle option) {
                  return option.registrationNumber.toUpperCase().contains(
                    textEditingValue.text.toUpperCase(),
                  );
                });
              },
              displayStringForOption: (db.Vehicle option) =>
                  option.registrationNumber,
              onSelected: (db.Vehicle selection) async {
                // 1. Set driver
                db.Driver? foundDriver;
                if (selection.driverId != null) {
                  try {
                    foundDriver = _drivers.firstWhere(
                      (d) => d.id == selection.driverId,
                    );
                  } catch (_) {
                    foundDriver = null;
                  }
                }

                // 2. Smart Tare Weight Prefill
                String? newTareWeight;
                if (selection.tareWeight != null) {
                  // A. From Master Data
                  newTareWeight = selection.tareWeight!.toStringAsFixed(0);
                } else {
                  // B. From Last Transaction
                  final lastTx = await _database.transactionDao
                      .getLastTransactionForVehicle(
                        selection.registrationNumber,
                      );
                  if (lastTx != null && lastTx.tareWeight != null) {
                    newTareWeight = lastTx.tareWeight!.toStringAsFixed(0);
                  }
                }

                setState(() {
                  _selectedVehicle = selection;
                  _selectedDriver = foundDriver;
                  if (newTareWeight != null) {
                    _tareWeightController.text = newTareWeight;
                  } else {
                    _tareWeightController.clear(); // Force manual entry
                  }
                });
              },
              fieldViewBuilder:
                  (
                    BuildContext context,
                    TextEditingController textEditingController,
                    FocusNode focusNode,
                    VoidCallback onFieldSubmitted,
                  ) {
                    return TextFormField(
                      controller: textEditingController,
                      focusNode: focusNode,
                      onFieldSubmitted: (String value) {
                        onFieldSubmitted();
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Required';
                        return null;
                      },
                      decoration: InputDecoration(
                        isDense: true,
                        filled: true,
                        fillColor: AppColors.white,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: BorderSide.none,
                        ),
                        suffixIcon: AuthService().isAdmin
                            ? IconButton(
                                icon: const Icon(
                                  Icons.add_circle_outline,
                                  color: AppColors.primaryOrange,
                                ),
                                tooltip: "Create New",
                                onPressed: _showAddVehicleDialog,
                                constraints: const BoxConstraints(
                                  minWidth: 40,
                                  minHeight: 40,
                                ),
                                padding: EdgeInsets.zero,
                              )
                            : null,
                      ),
                    );
                  },
              optionsViewBuilder:
                  (
                    BuildContext context,
                    AutocompleteOnSelected<db.Vehicle> onSelected,
                    Iterable<db.Vehicle> options,
                  ) {
                    return Align(
                      alignment: Alignment.topLeft,
                      child: Material(
                        elevation: 4.0,
                        child: SizedBox(
                          width: 250,
                          child: ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            itemCount: options.length,
                            itemBuilder: (BuildContext context, int index) {
                              final db.Vehicle option = options.elementAt(
                                index,
                              );
                              return ListTile(
                                title: Text(option.registrationNumber),
                                onTap: () {
                                  onSelected(option);
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    );
                  },
            ),
          ),
        ],
      ),
    );
  }

  // --- Quick Add Dialogs ---

  Future<void> _showAddVehicleDialog() async {
    final regController = TextEditingController();
    final ownerController = TextEditingController();
    final driverController = TextEditingController();
    final phoneController = TextEditingController();
    final tareController = TextEditingController();
    db.VehicleType? selectedType;

    await _showRichAddDialog(
      title: "Add New Vehicle",
      fields: [
        _buildDialogTextField(
          "Registration No *",
          regController,
          required: true,
        ),
        _buildDialogDropdown<db.VehicleType>(
          "Vehicle Type",
          _vehicleTypes,
          selectedType,
          (t) => t.typeName,
          (val) => selectedType = val,
        ),
        _buildDialogTextField("Owner / Company", ownerController),
        _buildDialogTextField("Driver Name", driverController),
        _buildDialogTextField("Driver Phone", phoneController, isNumber: true),
        _buildDialogTextField(
          "Tare Weight (Kg)",
          tareController,
          isNumber: true,
        ),
      ],
      onSave: () async {
        if (regController.text.isNotEmpty) {
          await _database.vehicleDao.createVehicle(
            db.VehiclesCompanion(
              registrationNumber: drift.Value(regController.text.toUpperCase()),
              vehicleTypeId: drift.Value(selectedType?.id),
              ownerCompanyName: drift.Value(ownerController.text),
              driverName: drift.Value(driverController.text),
              driverContactNumber: drift.Value(phoneController.text),
              tareWeight: drift.Value(double.tryParse(tareController.text)),
              isActive: const drift.Value(true),
            ),
          );
          await _initializeForm();
        }
      },
    );
  }

  Future<void> _showAddSupplierDialog() async {
    final nameController = TextEditingController();
    final contactController = TextEditingController();
    final phoneController = TextEditingController();
    final addressController = TextEditingController();
    final gstController = TextEditingController();
    final emailController = TextEditingController();
    final cityController = TextEditingController();

    await _showRichAddDialog(
      title: "Add New Supplier",
      fields: [
        _buildDialogTextField(
          "Supplier Name *",
          nameController,
          required: true,
        ),
        _buildDialogTextField("Contact Person", contactController),
        _buildDialogTextField("Phone Number", phoneController, isNumber: true),
        _buildDialogTextField("Email", emailController),
        _buildDialogTextField("City / State", cityController),
        _buildDialogTextField("GST Number", gstController),
        _buildDialogTextField("Address", addressController, maxLines: 2),
      ],
      onSave: () async {
        if (nameController.text.isNotEmpty) {
          final code =
              "SUP-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}";
          await _database.supplierDao.createSupplier(
            db.SuppliersCompanion(
              supplierCode: drift.Value(code),
              supplierName: drift.Value(nameController.text),
              contactPerson: drift.Value(contactController.text),
              phoneNumber: drift.Value(phoneController.text),
              email: drift.Value(emailController.text),
              cityState: drift.Value(cityController.text),
              gstNumber: drift.Value(gstController.text),
              address: drift.Value(addressController.text),
              isActive: const drift.Value(true),
            ),
          );
          await _initializeForm();
        }
      },
    );
  }

  Future<void> _showAddCustomerDialog() async {
    final nameController = TextEditingController();
    final contactController = TextEditingController();
    final phoneController = TextEditingController();
    final addressController = TextEditingController();
    final gstController = TextEditingController();
    final emailController = TextEditingController();
    final cityController = TextEditingController();

    await _showRichAddDialog(
      title: "Add New Customer",
      fields: [
        _buildDialogTextField(
          "Customer Name *",
          nameController,
          required: true,
        ),
        _buildDialogTextField("Contact Person", contactController),
        _buildDialogTextField("Phone Number", phoneController, isNumber: true),
        _buildDialogTextField("Email", emailController),
        _buildDialogTextField("City / State", cityController),
        _buildDialogTextField("GST Number", gstController),
        _buildDialogTextField("Address", addressController, maxLines: 2),
      ],
      onSave: () async {
        if (nameController.text.isNotEmpty) {
          final code =
              "CUST-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}";
          await _database.customerDao.createCustomer(
            db.CustomersCompanion(
              customerCode: drift.Value(code),
              customerName: drift.Value(nameController.text),
              contactPerson: drift.Value(contactController.text),
              phoneNumber: drift.Value(phoneController.text),
              email: drift.Value(emailController.text),
              cityState: drift.Value(cityController.text),
              gstNumber: drift.Value(gstController.text),
              address: drift.Value(addressController.text),
              isActive: const drift.Value(true),
            ),
          );
          await _initializeForm();
        }
      },
    );
  }

  Future<void> _showAddMaterialDialog() async {
    final nameController = TextEditingController();
    final codeController = TextEditingController();
    final hsnController = TextEditingController();
    final categoryController = TextEditingController();
    final rateController = TextEditingController();

    // Auto-generate a code suggestion
    codeController.text =
        "MAT-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}";

    await _showRichAddDialog(
      title: "Add New Material",
      fields: [
        _buildDialogTextField(
          "Material Name *",
          nameController,
          required: true,
        ),
        _buildDialogTextField("Material Code", codeController),
        _buildDialogTextField("HSN/SAC Code", hsnController),
        _buildDialogTextField("Category", categoryController),
        _buildDialogTextField("Rate per Unit", rateController, isNumber: true),
      ],
      onSave: () async {
        if (nameController.text.isNotEmpty) {
          await _database.materialDao.createMaterial(
            db.MaterialsCompanion(
              materialCode: drift.Value(codeController.text),
              materialName: drift.Value(nameController.text),
              hsnSacCode: drift.Value(hsnController.text),
              category: drift.Value(categoryController.text),
              ratePerUnit: drift.Value(double.tryParse(rateController.text)),
              isActive: const drift.Value(true),
            ),
          );
          await _initializeForm();
        }
      },
    );
  }

  Future<void> _showAddLocationDialog() async {
    final nameController = TextEditingController();
    final contactController = TextEditingController();
    final addressController = TextEditingController();
    final capacityController = TextEditingController();

    await _showRichAddDialog(
      title: "Add New Location",
      fields: [
        _buildDialogTextField(
          "Location / Branch Name *",
          nameController,
          required: true,
        ),
        _buildDialogTextField(
          "Weighbridge Capacity (Ton)",
          capacityController,
          isNumber: true,
        ),
        _buildDialogTextField("Contact Person", contactController),
        _buildDialogTextField("Address", addressController, maxLines: 2),
      ],
      onSave: () async {
        if (nameController.text.isNotEmpty) {
          final code =
              "LOC-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}";
          await _database.locationDao.createLocation(
            db.LocationsCompanion(
              branchCode: drift.Value(code),
              branchName: drift.Value(nameController.text),
              weighbridgeCapacity: drift.Value(
                double.tryParse(capacityController.text),
              ),
              contactPerson: drift.Value(contactController.text),
              address: drift.Value(addressController.text),
              isActive: const drift.Value(true),
            ),
          );
          await _initializeForm();
        }
      },
    );
  }

  Future<void> _showAddTransporterDialog() async {
    final nameController = TextEditingController();
    final contactController = TextEditingController();
    final phoneController = TextEditingController();
    final addressController = TextEditingController();
    final gstController = TextEditingController();

    await _showRichAddDialog(
      title: "Add New Transporter",
      fields: [
        _buildDialogTextField(
          "Transporter Name *",
          nameController,
          required: true,
        ),
        _buildDialogTextField("Contact Person", contactController),
        _buildDialogTextField("Phone / Email", phoneController),
        _buildDialogTextField("GST Number", gstController),
        _buildDialogTextField("Address", addressController, maxLines: 2),
      ],
      onSave: () async {
        if (nameController.text.isNotEmpty) {
          final code =
              "TRANS-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}";
          await _database.transporterDao.createTransporter(
            db.TransportersCompanion(
              transporterCode: drift.Value(code),
              transporterName: drift.Value(nameController.text),
              contactPerson: drift.Value(contactController.text),
              phoneEmail: drift.Value(phoneController.text),
              gstNumber: drift.Value(gstController.text),
              address: drift.Value(addressController.text),
              isActive: const drift.Value(true),
            ),
          );
          await _initializeForm();
        }
      },
    );
  }

  Future<void> _showAddDriverDialog() async {
    final nameController = TextEditingController();
    final licenseController = TextEditingController();
    final contactController = TextEditingController();
    final addressController = TextEditingController();

    await _showRichAddDialog(
      title: "Add New Driver",
      fields: [
        _buildDialogTextField("Driver Name *", nameController, required: true),
        _buildDialogTextField(
          "License Number *",
          licenseController,
          required: true,
        ),
        _buildDialogTextField(
          "Contact Number",
          contactController,
          isNumber: true,
        ),
        _buildDialogTextField("Address", addressController, maxLines: 2),
      ],
      onSave: () async {
        if (nameController.text.isNotEmpty &&
            licenseController.text.isNotEmpty) {
          final driverId =
              "DRV-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}";
          await _database.driverDao.createDriver(
            db.DriversCompanion(
              driverId: drift.Value(driverId),
              driverName: drift.Value(nameController.text),
              licenseNumber: drift.Value(licenseController.text),
              contactNumber: drift.Value(contactController.text),
              address: drift.Value(addressController.text),
              isActive: const drift.Value(true),
            ),
          );
          await _initializeForm();
        }
      },
    );
  }

  Widget _buildDialogTextField(
    String label,
    TextEditingController controller, {
    bool required = false,
    bool isNumber = false,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(fontSize: 13, color: AppColors.grey),
          isDense: true,
          filled: true,
          fillColor: AppColors.veryLightGrey,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppColors.grey.withOpacity(0.3)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppColors.grey.withOpacity(0.3)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.black), // Black focus
          ),
        ),
      ),
    );
  }

  Widget _buildDialogDropdown<T>(
    String label,
    List<T> items,
    T? value,
    String Function(T) labelExtractor,
    void Function(T?) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: DropdownButtonFormField<T>(
        value: value,
        items: items.map((item) {
          return DropdownMenuItem<T>(
            value: item,
            child: Text(
              labelExtractor(item),
              style: const TextStyle(fontSize: 14),
            ),
          );
        }).toList(),
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(fontSize: 13, color: AppColors.grey),
          isDense: true,
          filled: true,
          fillColor: AppColors.veryLightGrey,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppColors.grey.withOpacity(0.3)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppColors.grey.withOpacity(0.3)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.black),
          ),
        ),
      ),
    );
  }

  Future<void> _showRichAddDialog({
    required String title,
    required List<Widget> fields,
    required Future<void> Function() onSave,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          width: 500, // Fixed width for desktop consistency
          constraints: const BoxConstraints(maxHeight: 600),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 24,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.black, // Monochrome
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // Body
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: fields,
                  ),
                ),
              ),
              // Footer
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.grey,
                      ),
                      child: const Text("Cancel"),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () async {
                        try {
                          await onSave();
                          if (context.mounted) Navigator.pop(context);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Entry created successfully"),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Error: $e"),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.black, // Monochrome
                        foregroundColor: AppColors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text(
                        "Create",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
