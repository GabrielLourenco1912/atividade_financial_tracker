import 'package:financial_tracker/domain/entity/transaction_entity.dart';

import '../../common/errors/errors_classes.dart';
import '../../common/patterns/result.dart';

/// Contrato que define operações relacionadas ao estudante.
abstract class TransactionRepositoryContract {
  Future<Result<TransactionEntity, Failure>> getTransaction(String id);
  Future<Result<List<TransactionEntity>, Failure>> getAllTransactions();
  Future<Result<List<TransactionEntity>, Failure>> getTransactionsByType(
    TransactionType type,
  );
  Future<Result<List<TransactionEntity>, Failure>> getTransactionsByDate(
    DateTime startDate,
    DateTime endDate,
  );
  Future<Result<void, Failure>> updateTransaction(TransactionEntity transaction);
  Future<Result<void, Failure>> deleteTransaction(String id);
  Future<Result<void, Failure>> saveTransaction(TransactionEntity transaction);
}
