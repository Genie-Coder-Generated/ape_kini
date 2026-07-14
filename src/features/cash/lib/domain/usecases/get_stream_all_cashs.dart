import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:cash/domain/entities/cash_entity.dart';
import 'package:cash/domain/repositories/i_repositories/i_cash_repository.dart';
import 'package:cash/applications/data/models/cash_list_query.dart';

class GetStreamAllCashs
    implements IOptionStreamUseCase<List<CashEntity>, CashListQuery> {
  final ICashRepository _iCashRepository;

  GetStreamAllCashs(this._iCashRepository);

  @override
  Option<Stream<List<CashEntity>>> call(CashListQuery params) =>
      _iCashRepository.getStreamAllCashs(params);
}
