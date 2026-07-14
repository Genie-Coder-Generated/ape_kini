import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';

import '../entities/sell_transaction_entity.dart';
import '../repositories/i_repositories/i_sell_transaction_repository.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_list_query.dart';

class GetAllSellTransactions
    implements
        IEitherUseCase<List<SellTransactionEntity>, SellTransactionListQuery> {
  final ISellTransactionRepository _iSellTransactionRepository;

  GetAllSellTransactions(this._iSellTransactionRepository);

  @override
  Future<Either<IFailure, List<SellTransactionEntity>>> call(
          SellTransactionListQuery params) async =>
      _iSellTransactionRepository.getAllSellTransactions(params);
}
