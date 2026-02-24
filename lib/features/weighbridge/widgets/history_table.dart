import 'package:flutter/material.dart';
import 'dart:io';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/database/database_provider.dart';
import '../../../../core/auth/auth_service.dart';
import '../../../../core/database/database.dart';
import '../../../../core/services/ticket_service.dart';

class HistoryTable extends StatefulWidget {
  final Function(WeighbridgeTransaction)? onEdit;
  final bool showPagination;

  const HistoryTable({super.key, this.onEdit, this.showPagination = true});

  @override
  State<HistoryTable> createState() => HistoryTableState();
}

class HistoryTableState extends State<HistoryTable> {
  final _database = DatabaseProvider().database;
  List<WeighbridgeTransaction> _transactions = [];
  bool _isLoading = true;
  int _currentPage = 0;
  int _limit = 10;

  // Filter controllers
  final TextEditingController _vehicleNoController = TextEditingController();
  final TextEditingController _originController = TextEditingController();
  final TextEditingController _destinationController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

  int? _sortColumnIndex;
  bool _isAscending = true;

  void _onSort<T>(
    Comparable<T> Function(WeighbridgeTransaction d) getField,
    int columnIndex,
    bool ascending,
  ) {
    setState(() {
      _sortColumnIndex = columnIndex;
      _isAscending = ascending;
      _transactions.sort((a, b) {
        final aValue = getField(a);
        final bValue = getField(b);
        return ascending
            ? Comparable.compare(aValue, bValue)
            : Comparable.compare(bValue, aValue);
      });
    });
  }

  @override
  void initState() {
    super.initState();
    loadTransactions();
  }

  @override
  void dispose() {
    _vehicleNoController.dispose();
    _originController.dispose();
    _destinationController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> loadTransactions() async {
    setState(() => _isLoading = true);
    try {
      final transactions = await _database.transactionDao.getRecentTransactions(
        limit: _limit,
        offset: _currentPage * _limit,
      );
      setState(() {
        _transactions = transactions;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading transactions: $e')),
        );
      }
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        _dateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  Future<void> _searchTransactions() async {
    setState(() => _isLoading = true);
    try {
      DateTime? searchDate;
      if (_dateController.text.isNotEmpty) {
        try {
          searchDate = DateFormat('yyyy-MM-dd').parse(_dateController.text);
        } catch (_) {
          // Ignore invalid dates
        }
      }

      final results = await _database.transactionDao.searchTransactions(
        limit: _limit,
        offset: _currentPage * _limit,
        vehicleNumber: _vehicleNoController.text,
        loadingPlace:
            _originController.text, // Mapping "Origin City" to Loading Place
        unloadingPlace:
            _destinationController.text, // "Destination" to Unloading Place
        startDate: searchDate,
        endDate: searchDate, // Single date search for now
      );

      setState(() {
        _transactions = results;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error searching: $e')));
      }
    }
  }

  Future<void> _deleteTransaction(int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Transaction'),
        content: const Text(
          'Are you sure you want to delete this transaction?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _database.transactionDao.deleteTransaction(id);
      loadTransactions();
    }
  }

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final isAdmin = authService.isAdmin;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "History",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildFilterChip("Vehicle No.", _vehicleNoController),
                        const SizedBox(width: 8),
                        _buildFilterChip("Origin City", _originController),
                        const SizedBox(width: 8),
                        _buildFilterChip("Destination", _destinationController),
                        const SizedBox(width: 8),
                        _buildFilterChip(
                          "Date",
                          _dateController,
                          onTap: () => _selectDate(context),
                          readOnly: true,
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: _searchTransactions,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.black,
                            foregroundColor: AppColors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                          ),
                          child: const Text("Search"),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          // Table with horizontal scroll
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _transactions.isEmpty
                ? const Center(
                    child: Text(
                      "No transactions found",
                      style: TextStyle(color: AppColors.grey),
                    ),
                  )
                : LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minWidth: constraints.maxWidth,
                            ),
                            child: DataTable(
                              headingRowColor: MaterialStateProperty.all(
                                AppColors.veryLightGrey,
                              ),
                              columnSpacing: 24,
                              horizontalMargin: 16,
                              sortColumnIndex: _sortColumnIndex,
                              sortAscending: _isAscending,
                              columns: [
                                const DataColumn(
                                  label: Text(
                                    "S.No",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                DataColumn(
                                  label: const Text(
                                    "Date",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  onSort: (columnIndex, ascending) {
                                    _onSort(
                                      (d) => d.ticketDate,
                                      columnIndex,
                                      ascending,
                                    );
                                  },
                                ),
                                DataColumn(
                                  label: const Text(
                                    "RST No.",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  onSort: (columnIndex, ascending) {
                                    _onSort(
                                      (d) => d.ticketNumber,
                                      columnIndex,
                                      ascending,
                                    );
                                  },
                                ),
                                DataColumn(
                                  label: const Text(
                                    "Vehicle No.",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  onSort: (columnIndex, ascending) {
                                    _onSort(
                                      (d) => d.vehicleNumber ?? "",
                                      columnIndex,
                                      ascending,
                                    );
                                  },
                                ),
                                DataColumn(
                                  label: const Text(
                                    "Material Name",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  onSort: (columnIndex, ascending) {
                                    _onSort(
                                      (d) => d.materialName ?? "",
                                      columnIndex,
                                      ascending,
                                    );
                                  },
                                ),
                                DataColumn(
                                  label: const Text(
                                    "Loading",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  onSort: (columnIndex, ascending) {
                                    _onSort(
                                      (d) => d.loadingPlace ?? "",
                                      columnIndex,
                                      ascending,
                                    );
                                  },
                                ),
                                DataColumn(
                                  label: const Text(
                                    "Unloading Place",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  onSort: (columnIndex, ascending) {
                                    _onSort(
                                      (d) => d.unloadingPlace ?? "",
                                      columnIndex,
                                      ascending,
                                    );
                                  },
                                ),
                                DataColumn(
                                  label: const Text(
                                    "Tare weight",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  numeric: true,
                                  onSort: (columnIndex, ascending) {
                                    _onSort(
                                      (d) => d.tareWeight ?? 0,
                                      columnIndex,
                                      ascending,
                                    );
                                  },
                                ),
                                DataColumn(
                                  label: const Text(
                                    "Gross weight",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  numeric: true,
                                  onSort: (columnIndex, ascending) {
                                    _onSort(
                                      (d) => d.grossWeight ?? 0,
                                      columnIndex,
                                      ascending,
                                    );
                                  },
                                ),
                                DataColumn(
                                  label: const Text(
                                    "Net weight",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  numeric: true,
                                  onSort: (columnIndex, ascending) {
                                    _onSort(
                                      (d) {
                                        if (d.grossWeight != null &&
                                            d.tareWeight != null) {
                                          return (d.grossWeight! -
                                                  d.tareWeight!)
                                              .abs();
                                        }
                                        return 0;
                                      },
                                      columnIndex,
                                      ascending,
                                    );
                                  },
                                ),
                                DataColumn(
                                  label: const Text(
                                    "Status",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  onSort: (columnIndex, ascending) {
                                    _onSort(
                                      (d) => d.status,
                                      columnIndex,
                                      ascending,
                                    );
                                  },
                                ),
                                const DataColumn(
                                  label: Text(
                                    "Receipt",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                const DataColumn(
                                  label: Text(
                                    "Photos",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                if (isAdmin)
                                  const DataColumn(
                                    label: Text(
                                      "Actions",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                              ],
                              rows: _transactions.asMap().entries.map((entry) {
                                final index = entry.key;
                                final transaction = entry.value;

                                // Determine display status
                                String statusText = "Done";
                                Color statusColor = Colors.green;

                                if (transaction.grossWeight == null) {
                                  statusText = "Pending Gross";
                                  statusColor = Colors.orange;
                                } else if (transaction.tareWeight == null) {
                                  statusText = "Pending Tare";
                                  statusColor = Colors.orange;
                                }

                                return DataRow(
                                  cells: [
                                    DataCell(
                                      Text(
                                        "${(_currentPage * _limit) + index + 1}",
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                    DataCell(
                                      Text(
                                        DateFormat(
                                          'dd/MM/yyyy',
                                        ).format(transaction.ticketDate),
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                    DataCell(
                                      Text(
                                        transaction.ticketNumber,
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                    DataCell(
                                      Text(
                                        transaction.vehicleNumber ?? "-",
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                    DataCell(
                                      Text(
                                        transaction.materialName ?? "-",
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                    DataCell(
                                      Text(
                                        transaction.loadingPlace ?? "-",
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                    DataCell(
                                      Text(
                                        transaction.unloadingPlace ?? "-",
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                    DataCell(
                                      Text(
                                        transaction.tareWeight != null
                                            ? "${transaction.tareWeight!.toStringAsFixed(0)} KG"
                                            : "-",
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                    DataCell(
                                      Text(
                                        transaction.grossWeight != null
                                            ? "${transaction.grossWeight!.toStringAsFixed(0)} KG"
                                            : "-",
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                    DataCell(
                                      Text(
                                        transaction.grossWeight != null &&
                                                transaction.tareWeight != null
                                            ? "${(transaction.grossWeight! - transaction.tareWeight!).abs().toStringAsFixed(0)} KG"
                                            : "-",
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                    DataCell(
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: statusColor.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(
                                            4,
                                          ),
                                          border: Border.all(
                                            color: statusColor.withOpacity(0.5),
                                          ),
                                        ),
                                        child: Text(
                                          statusText,
                                          style: TextStyle(
                                            color: statusColor,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ),
                                    DataCell(
                                      IconButton(
                                        icon: const Icon(
                                          Icons.print,
                                          size: 18,
                                          color: Colors.blueGrey,
                                        ),
                                        onPressed: () async {
                                          await TicketService().printTicket(
                                            transaction,
                                          );
                                        },
                                        tooltip: "Print Receipt",
                                      ),
                                    ),
                                    DataCell(
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (transaction.grossWeightImage !=
                                              null)
                                            IconButton(
                                              icon: const Icon(
                                                Icons.outbox,
                                                color: Colors.black87,
                                                size: 20,
                                              ),
                                              tooltip:
                                                  "View Gross Weight Image",
                                              onPressed: () => _showImageDialog(
                                                context,
                                                transaction.grossWeightImage!,
                                                "Gross Weight Image",
                                              ),
                                            ),
                                          if (transaction.tareWeightImage !=
                                              null)
                                            IconButton(
                                              icon: const Icon(
                                                Icons.inbox,
                                                color: Colors.black87,
                                                size: 20,
                                              ),
                                              tooltip: "View Tare Weight Image",
                                              onPressed: () => _showImageDialog(
                                                context,
                                                transaction.tareWeightImage!,
                                                "Tare Weight Image",
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                    if (isAdmin)
                                      DataCell(
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              icon: const Icon(
                                                Icons.edit,
                                                size: 18,
                                                color: Colors.blue,
                                              ),
                                              onPressed: () => widget.onEdit
                                                  ?.call(transaction),
                                              tooltip: "Edit",
                                            ),
                                            IconButton(
                                              icon: const Icon(
                                                Icons.delete,
                                                size: 18,
                                                color: Colors.red,
                                              ),
                                              onPressed: () =>
                                                  _deleteTransaction(
                                                    transaction.id,
                                                  ),
                                              tooltip: "Delete",
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
          // Pagination Footer
          if (widget.showPagination)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text("Rows per page:"),
                  const SizedBox(width: 8),
                  DropdownButton<int>(
                    value: _limit,
                    items: [10, 20, 50, 100].map((e) {
                      return DropdownMenuItem(
                        value: e,
                        child: Text(e.toString()),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() {
                          _limit = val;
                          _currentPage = 0;
                        });
                        loadTransactions();
                      }
                    },
                  ),
                  const SizedBox(width: 24),
                  IconButton(
                    icon: const Icon(Icons.chevron_left),
                    onPressed: _currentPage > 0
                        ? () {
                            setState(() => _currentPage--);
                            loadTransactions();
                          }
                        : null,
                  ),
                  Text("Page ${_currentPage + 1}"),
                  IconButton(
                    icon: const Icon(Icons.chevron_right),
                    onPressed: _transactions.length == _limit
                        ? () {
                            // If we have a full page, we assume there MIGHT be next page.
                            // Ideal: Check if there's more. But this is simple pagination.
                            setState(() => _currentPage++);
                            loadTransactions();
                          }
                        : null,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(
    String label,
    TextEditingController controller, {
    VoidCallback? onTap,
    bool readOnly = false,
  }) {
    return Container(
      width: 150,
      height: 36,
      padding: const EdgeInsets.symmetric(
        horizontal: 0,
      ), // Remove container padding, handle in input
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.veryLightGrey,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        onTap: onTap,
        textAlignVertical: TextAlignVertical.center,
        style: const TextStyle(fontSize: 12),
        decoration: InputDecoration(
          hintText: label,
          hintStyle: const TextStyle(fontSize: 12, color: AppColors.grey),
          border: InputBorder.none,
          isCollapsed: true,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
          ),
        ),
      ),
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
}
