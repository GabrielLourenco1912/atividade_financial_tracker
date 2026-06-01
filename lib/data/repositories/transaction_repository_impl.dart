import '../../common/errors/errors_classes.dart';
import '../../common/patterns/result.dart';
import '../../domain/entity/transaction_entity.dart';
import '../services/transaction_storage_contract.dart';
import 'transaction_repository_contract.dart';

class TransactionRepositoryImpl implements TransactionRepositoryContract {
  final TransactionStorageContract _dataSource;

  TransactionRepositoryImpl({required TransactionStorageContract dataSource})
    : _dataSource = dataSource;

  @override
  Future<Result<void, Failure>> deleteTransaction(String id) {
    return _dataSource.removeTransaction(id);
  }

  @override
  Future<Result<List<TransactionEntity>, Failure>> getAllTransactions() {
    return _dataSource.fetchAllTransactions();
  }

  @override
  Future<Result<TransactionEntity, Failure>> getTransaction(String id) {
    // TODO: implement getTransacion
    throw UnimplementedError();
  }

  @override
  Future<Result<List<TransactionEntity>, Failure>> getTransactionsByType(
    TransactionType type,
  ) {
    // TODO: implement getTransacionsByTipe
    throw UnimplementedError();
  }

  @override
  Future<Result<void, Failure>> updateTransaction(TransactionEntity transaction) {
    return _dataSource.updateTransaction(transaction);
  }

  @override
  Future<Result<void, Failure>> saveTransaction(TransactionEntity transaction) {
    return _dataSource.storeTransaction(transaction);
  }

  @override
  Future<Result<List<TransactionEntity>, Failure>> getTransactionsByDate(
    DateTime startDate,
    DateTime endDate,
  ) {
    return _dataSource.fetchTransactionsByDate(startDate, endDate);
  }
}
