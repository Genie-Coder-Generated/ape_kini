import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_delete_data.dart';
import 'package:sell_transaction/domain/repositories/i_repositories/i_sell_transaction_repository.dart';

class DeleteSellTransaction
    implements IEitherUseCase<bool, SellTransactionDeleteData> {
  final ISellTransactionRepository _iSellTransactionRepository;

  DeleteSellTransaction(this._iSellTransactionRepository);

  @override
  Future<Either<IFailure, bool>> call(SellTransactionDeleteData params) async =>
      _iSellTransactionRepository.deleteSellTransaction(params);
}
