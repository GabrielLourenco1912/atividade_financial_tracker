import '../../common/errors/errors_classes.dart';
import '../../common/patterns/result.dart';
import '../../domain/entity/transaction_entity.dart';

abstract class TransactionStorageContract {
  Future<Result<TransactionEntity, Failure>> fetchTransaction(String id);
  Future<Result<List<TransactionEntity>, Failure>> fetchAllTransactions();
  Future<Result<List<TransactionEntity>, Failure>> fetchTransactionsByType(
    TransactionType type,
  );
  Future<Result<List<TransactionEntity>, Failure>> fetchTransactionsByDate(
    DateTime startDate,
    DateTime endDate,
  );
  Future<Result<void, Failure>> removeTransaction(String id);
  Future<Result<void, Failure>> updateTransaction(TransactionEntity transaction);
  Future<Result<void, Failure>> storeTransaction(TransactionEntity transaction);
}
