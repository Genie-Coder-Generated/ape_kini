import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:cash/domain/entities/cash_entity.dart';
import 'package:cash/domain/repositories/i_repositories/i_cash_repository.dart';
import 'package:cash/applications/data/models/cash_query.dart';

class GetCash implements IEitherUseCase<CashEntity, CashQuery> {
  final ICashRepository _iCashRepository;

  GetCash(this._iCashRepository);

  @override
  Future<Either<IFailure, CashEntity>> call(CashQuery params) async =>
      _iCashRepository.getCash(params);
}
