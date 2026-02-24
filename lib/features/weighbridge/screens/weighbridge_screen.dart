import 'package:flutter/material.dart';
import '../../../../core/database/database.dart' as db;
import '../../../../core/theme/app_colors.dart';
import '../../../../core/auth/auth_service.dart';
import '../widgets/pending_list.dart';
import '../widgets/transaction_form.dart';

import 'configuration_screen.dart';
import 'full_history_screen.dart';
import '../../auth/screens/login_screen.dart';
import '../../../../core/services/ticket_service.dart';
import '../../../../core/database/database_provider.dart';

class WeighbridgeScreen extends StatefulWidget {
  const WeighbridgeScreen({super.key});

  @override
  State<WeighbridgeScreen> createState() => _WeighbridgeScreenState();
}

class _WeighbridgeScreenState extends State<WeighbridgeScreen> {
  // Database type alias for clarity usage would need database import but dynamic is risky,
  // relying on inferred type or specific import in this file.
  // Checking imports: database_provider is imported, but database.dart is implicitly needed for the type.
  // Actually line 12 has database_provider.
  // We need to store the transaction object.
  // Code snippet shows imports "../widgets/transaction_form.dart" which usually exports or uses the type.
  // Let's use 'dynamic' or var for safety if type isn't exported, but TransactionForm expects db.WeighbridgeTransaction.
  // 'import '../../../../core/database/database.dart' as db;' is NOT present in the file content I viewed (Step 651).
  // Wait, Step 651 has `import '../../../../core/database/database_provider.dart';`
  // I should add `import '../../../../core/database/database.dart';` if not present.
  // It is NOT in lines 1-12 of Step 651.
  // I will add the import in a separate step or assume I can use 'dynamic' for now but strictly passing to TransactionForm requires type.
  // Actually, TransactionForm.dart imports database as db.
  // I will add the import.

  db.WeighbridgeTransaction? _selectedTransaction;

  void _onTransactionSelected(transaction) {
    setState(() {
      _selectedTransaction = transaction;
    });
  }

  void _onTransactionSaved() {
    setState(() {
      _selectedTransaction = null;
    });
    // Refresh history table
    // _historyKey.currentState?.loadTransactions();
  }

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final currentUser = authService.currentUser;

    return Scaffold(
      backgroundColor: AppColors.veryLightGrey,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Top Bar with Actions and User Info
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left side - Action buttons
                Row(
                  children: [
                    _buildTopActionButton(
                      "Recent transactions",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const FullHistoryScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 12),
                    _buildTopActionButton(
                      "Quick reprint",
                      onTap: () async {
                        final db = DatabaseProvider().database;
                        final completion = await db.transactionDao
                            .getCompletedTransactions(limit: 1);
                        if (completion.isNotEmpty) {
                          await TicketService().printTicket(completion.first);
                        } else {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "No completed transactions found to print",
                                ),
                              ),
                            );
                          }
                        }
                      },
                    ),
                    const SizedBox(width: 12),
                    // Only show Configuration button for Admin users
                    if (authService.isAdmin)
                      _buildTopActionButton(
                        "Configuration",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ConfigurationScreen(),
                            ),
                          );
                        },
                      ),
                  ],
                ),
                // Right side - User info and logout
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // User info
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.lightGrey.withOpacity(0.5),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              authService.isAdmin
                                  ? Icons.admin_panel_settings
                                  : Icons.person,
                              size: 18,
                              color: AppColors.grey,
                            ),
                            const SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  currentUser?.fullName ?? 'User',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                    color: AppColors.black,
                                  ),
                                ),
                                Text(
                                  currentUser?.role ?? 'Unknown',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: AppColors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Logout button
                      _buildTopActionButton(
                        "Logout",
                        icon: Icons.logout,
                        onTap: () async {
                          await authService.logout();
                          if (context.mounted) {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => const LoginScreen(),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Left Panel: Pending Gross
                  Column(
                    children: [
                      const SizedBox(height: 24),
                      Expanded(
                        child: SizedBox(
                          width: 220,
                          child: PendingList(
                            selectedTransaction: _selectedTransaction,
                            onTransactionSelected: _onTransactionSelected,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 24),
                  // Right Panel: Form
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      clipBehavior: Clip.hardEdge,
                      child: SingleChildScrollView(
                        padding: EdgeInsets.zero,
                        child: TransactionForm(
                          selectedTransaction: _selectedTransaction,
                          onTransactionSaved: _onTransactionSaved,
                          onNewPressed: () {
                            setState(() {
                              _selectedTransaction = null;
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ), // Closes Column
      ), // Closes Padding
    ); // Closes Scaffold
  }

  Widget _buildTopActionButton(
    String label, {
    IconData? icon,
    VoidCallback? onTap,
  }) {
    return InkWell(
      // Make it tappable
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.lightGrey.withOpacity(0.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: AppColors.black),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
