import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:cash/applications/data/models/cash_delete_data.dart';
import 'package:cash/domain/repositories/i_repositories/i_cash_repository.dart';

class DeleteCash implements IEitherUseCase<bool, CashDeleteData> {
  final ICashRepository _iCashRepository;

  DeleteCash(this._iCashRepository);

  @override
  Future<Either<IFailure, bool>> call(CashDeleteData params) async =>
      _iCashRepository.deleteCash(params);
}
