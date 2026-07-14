import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
import 'package:sell_transaction/domain/repositories/i_repositories/i_sell_transaction_repository.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_query.dart';

class GetSellTransaction
    implements IEitherUseCase<SellTransactionEntity, SellTransactionQuery> {
  final ISellTransactionRepository _iSellTransactionRepository;

  GetSellTransaction(this._iSellTransactionRepository);

  @override
  Future<Either<IFailure, SellTransactionEntity>> call(
          SellTransactionQuery params) async =>
      _iSellTransactionRepository.getSellTransaction(params);
}
