import 'package:drift/drift.dart';
import '../database.dart';

part 'transaction_dao.g.dart';

@DriftAccessor(
  tables: [
    WeighbridgeTransactions,
    Vehicles,
    Materials,
    Customers,
    Suppliers,
    Locations,
  ],
)
class TransactionDao extends DatabaseAccessor<AppDatabase>
    with _$TransactionDaoMixin {
  TransactionDao(AppDatabase db) : super(db);

  // Create a new transaction
  Future<int> createTransaction(WeighbridgeTransactionsCompanion transaction) {
    return into(weighbridgeTransactions).insert(transaction);
  }

  // Update a transaction
  Future<bool> updateTransaction(WeighbridgeTransaction transaction) {
    return update(weighbridgeTransactions).replace(transaction);
  }

  // Get transaction by ID
  Future<WeighbridgeTransaction?> getTransactionById(int id) {
    return (select(
      weighbridgeTransactions,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  // Get transaction by ticket number
  Future<WeighbridgeTransaction?> getTransactionByTicketNumber(
    String ticketNumber,
  ) {
    return (select(
      weighbridgeTransactions,
    )..where((t) => t.ticketNumber.equals(ticketNumber))).getSingleOrNull();
  }

  // Watch all pending transactions (GROSS and TARE)
  Stream<List<WeighbridgeTransaction>> watchAllPendingTransactions() {
    return (select(weighbridgeTransactions)
          ..where(
            (t) =>
                t.status.equals('PENDING_GROSS') |
                t.status.equals('PENDING_TARE'),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  // Get all pending gross transactions
  Future<List<WeighbridgeTransaction>> getPendingGrossTransactions() {
    return (select(weighbridgeTransactions)
          ..where((t) => t.status.equals('PENDING_GROSS'))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  // Get all pending tare transactions
  Future<List<WeighbridgeTransaction>> getPendingTareTransactions() {
    return (select(weighbridgeTransactions)
          ..where((t) => t.status.equals('PENDING_TARE'))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  // Get recent transactions (all statuses)
  // Get recent transactions (all statuses) with pagination
  Future<List<WeighbridgeTransaction>> getRecentTransactions({
    int limit = 20,
    int offset = 0,
  }) {
    return (select(weighbridgeTransactions)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
          ..limit(limit, offset: offset))
        .get();
  }

  // Get completed transactions with pagination
  Future<List<WeighbridgeTransaction>> getCompletedTransactions({
    int limit = 50,
    int offset = 0,
  }) {
    return (select(weighbridgeTransactions)
          ..where((t) => t.status.equals('COMPLETED'))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
          ..limit(limit, offset: offset))
        .get();
  }

  // Search transactions with multiple filters
  Future<List<WeighbridgeTransaction>> searchTransactions({
    String? vehicleNumber,
    DateTime? startDate,
    DateTime? endDate,
    String? loadingPlace,
    String? unloadingPlace,
    int limit = 100, // Default limit for search
    int offset = 0,
  }) {
    return (select(weighbridgeTransactions)
          ..where((t) {
            Expression<bool> predicate = const Constant(true);
            if (vehicleNumber != null && vehicleNumber.isNotEmpty) {
              predicate &= t.vehicleNumber.like('%$vehicleNumber%');
            }
            if (startDate != null) {
              predicate &= t.ticketDate.isBiggerOrEqualValue(startDate);
            }
            if (endDate != null) {
              // Add one day to include the end date fully if it's just a date without time
              final end = endDate
                  .add(const Duration(days: 1))
                  .subtract(const Duration(seconds: 1));
              predicate &= t.ticketDate.isSmallerOrEqualValue(end);
            }
            if (loadingPlace != null && loadingPlace.isNotEmpty) {
              predicate &= t.loadingPlace.like('%$loadingPlace%');
            }
            if (unloadingPlace != null && unloadingPlace.isNotEmpty) {
              predicate &= t.unloadingPlace.like('%$unloadingPlace%');
            }
            return predicate;
          })
          ..orderBy([(t) => OrderingTerm.desc(t.ticketDate)])
          ..limit(limit, offset: offset))
        .get();
  }

  // Search transactions by vehicle number
  Future<List<WeighbridgeTransaction>> searchByVehicleNumber(
    String vehicleNumber,
  ) {
    return (select(weighbridgeTransactions)
          ..where((t) => t.vehicleNumber.like('%$vehicleNumber%'))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  // Get last transaction for a specific vehicle number
  Future<WeighbridgeTransaction?> getLastTransactionForVehicle(
    String vehicleNumber,
  ) {
    return (select(weighbridgeTransactions)
          ..where((t) => t.vehicleNumber.equals(vehicleNumber))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
          ..limit(1))
        .getSingleOrNull();
  }

  // Search transactions by date range
  Future<List<WeighbridgeTransaction>> searchByDateRange(
    DateTime startDate,
    DateTime endDate,
  ) {
    return (select(weighbridgeTransactions)
          ..where(
            (t) =>
                t.ticketDate.isBiggerOrEqualValue(startDate) &
                t.ticketDate.isSmallerOrEqualValue(endDate),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.ticketDate)]))
        .get();
  }

  // Update gross weight
  Future<bool> updateGrossWeight({
    required int transactionId,
    required double grossWeight,
    required DateTime grossWeightTime,
  }) async {
    final transaction = await getTransactionById(transactionId);
    if (transaction == null) return false;

    return update(weighbridgeTransactions).replace(
      transaction.copyWith(
        grossWeight: Value(grossWeight),
        grossWeightTime: Value(grossWeightTime),
        status: 'PENDING_TARE',
        updatedAt: DateTime.now(),
      ),
    );
  }

  // Update tare weight and complete transaction
  Future<bool> updateTareWeightAndComplete({
    required int transactionId,
    required double tareWeight,
    required DateTime tareWeightTime,
  }) async {
    final transaction = await getTransactionById(transactionId);
    if (transaction == null) return false;

    final grossWeight = transaction.grossWeight ?? 0;
    final netWeight = grossWeight - tareWeight;

    return update(weighbridgeTransactions).replace(
      transaction.copyWith(
        tareWeight: Value(tareWeight),
        tareWeightTime: Value(tareWeightTime),
        netWeight: Value(netWeight),
        status: 'COMPLETED',
        updatedAt: DateTime.now(),
      ),
    );
  }

  // Delete transaction
  Future<int> deleteTransaction(int id) {
    return (delete(
      weighbridgeTransactions,
    )..where((t) => t.id.equals(id))).go();
  }

  // Get all transactions (for reports)
  Future<List<WeighbridgeTransaction>> getAllTransactions() {
    return (select(
      weighbridgeTransactions,
    )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();
  }

  // Generate next ticket number
  Future<String> generateTicketNumber() async {
    final lastTransaction =
        await (select(weighbridgeTransactions)
              ..orderBy([(t) => OrderingTerm.desc(t.id)])
              ..limit(1))
            .getSingleOrNull();

    if (lastTransaction == null) {
      return '706555'; // Starting number
    }

    final lastNumber = int.tryParse(lastTransaction.ticketNumber) ?? 706554;
    return (lastNumber + 1).toString();
  }
}
