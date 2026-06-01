import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../../common/errors/errors_classes.dart';
import '../../common/patterns/result.dart';
import '../../data/repositories/transaction_repository_contract.dart';
import '../entity/transaction_entity.dart';
import 'use_case_contract.dart';

typedef UpTransactionParams = ({TransactionEntity transaction});

class UpTransactionUseCaseImpl
    implements
        IUseCaseContract<
            Result<void, Failure>,
            UpTransactionParams
        > {
  final TransactionRepositoryContract repo;

  UpTransactionUseCaseImpl(this.repo);

  @override
  Future<Result<void, Failure>> call(UpTransactionParams params) {
    return repo.updateTransaction(params.transaction);
  }
}
