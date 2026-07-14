import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_form_data.dart';
import 'package:sell_transaction/domain/repositories/i_repositories/i_sell_transaction_repository.dart';

class UpdateSellTransaction
    implements IEitherUseCase<bool, SellTransactionFormData> {
  final ISellTransactionRepository _iSellTransactionRepository;

  UpdateSellTransaction(this._iSellTransactionRepository);

  @override
  Future<Either<IFailure, bool>> call(SellTransactionFormData params) async =>
      _iSellTransactionRepository.updateSellTransaction(params);
}
