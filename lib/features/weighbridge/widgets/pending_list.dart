import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/database/database_provider.dart';
import '../../../../core/database/database.dart' as db;

class PendingList extends StatefulWidget {
  final db.WeighbridgeTransaction? selectedTransaction;
  final Function(db.WeighbridgeTransaction?)? onTransactionSelected;

  const PendingList({
    super.key,
    this.selectedTransaction,
    this.onTransactionSelected,
  });

  @override
  State<PendingList> createState() => _PendingListState();
}

class _PendingListState extends State<PendingList> {
  final _database = DatabaseProvider().database;

  void _selectTransaction(db.WeighbridgeTransaction transaction) {
    if (widget.onTransactionSelected != null) {
      widget.onTransactionSelected!(transaction);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 12.0),
          child: Text(
            "Pending Transactions",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
          ),
        ),
        Expanded(
          child: StreamBuilder<List<db.WeighbridgeTransaction>>(
            stream: _database.transactionDao.watchAllPendingTransactions(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              final transactions = snapshot.data ?? [];

              if (transactions.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.inbox_outlined,
                        size: 48,
                        color: AppColors.grey.withOpacity(0.5),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "No pending transactions",
                        style: TextStyle(
                          color: AppColors.grey.withOpacity(0.7),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                );
              }

              return ListView.separated(
                key: const PageStorageKey('pendingList'),
                itemCount: transactions.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                itemBuilder: (context, index) =>
                    _buildPendingCard(transactions[index]),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPendingCard(db.WeighbridgeTransaction transaction) {
    final isSelected = widget.selectedTransaction?.id == transaction.id;

    return GestureDetector(
      onTap: () => _selectTransaction(transaction),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.white : AppColors.pendingGridBg,
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(color: AppColors.primaryOrange, width: 2)
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    transaction.vehicleNumber ?? 'N/A',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  transaction.ticketNumber,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.black.withOpacity(0.6),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Display Logic for weights based on status
            if (transaction.grossWeight != null)
              Text(
                "Gross Weight: ${transaction.grossWeight!.toStringAsFixed(0)} KG",
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.black.withOpacity(0.7),
                ),
              ),
            if (transaction.tareWeight != null)
              Text(
                "Tare Weight: ${transaction.tareWeight!.toStringAsFixed(0)} KG",
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.black.withOpacity(0.7),
                ),
              ),

            Text(
              "Created: ${DateFormat('dd/MM/yyyy HH:mm').format(transaction.createdAt)}",
              style: TextStyle(
                fontSize: 12,
                color: AppColors.black.withOpacity(0.7),
              ),
            ),
            if (transaction.materialName != null) ...[
              const SizedBox(height: 4),
              Text(
                "Material: ${transaction.materialName}",
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.black.withOpacity(0.6),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _selectTransaction(transaction),
                style: ElevatedButton.styleFrom(
                  backgroundColor: transaction.status == 'PENDING_TARE'
                      ? AppColors.primaryOrange
                      : const Color(0xFF1F2937),
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  transaction.status == 'PENDING_GROSS'
                      ? "Gross Pending"
                      : "Tare Pending",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
