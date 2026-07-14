import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:earning/domain/entities/earning_entity.dart';
import 'package:earning/domain/repositories/i_repositories/i_earning_repository.dart';
import 'package:earning/applications/data/models/earning_list_query.dart';

class GetStreamAllEarnings
    implements IOptionStreamUseCase<List<EarningEntity>, EarningListQuery> {
  final IEarningRepository _iEarningRepository;

  GetStreamAllEarnings(this._iEarningRepository);

  @override
  Option<Stream<List<EarningEntity>>> call(EarningListQuery params) =>
      _iEarningRepository.getStreamAllEarnings(params);
}
