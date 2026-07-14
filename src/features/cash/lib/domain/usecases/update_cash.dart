import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:cash/applications/data/models/cash_form_data.dart';
import 'package:cash/domain/repositories/i_repositories/i_cash_repository.dart';

class UpdateCash implements IEitherUseCase<bool, CashFormData> {
  final ICashRepository _iCashRepository;

  UpdateCash(this._iCashRepository);

  @override
  Future<Either<IFailure, bool>> call(CashFormData params) async =>
      _iCashRepository.updateCash(params);
}
