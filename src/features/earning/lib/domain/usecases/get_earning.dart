import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:earning/domain/entities/earning_entity.dart';
import 'package:earning/domain/repositories/i_repositories/i_earning_repository.dart';
import 'package:earning/applications/data/models/earning_query.dart';

class GetEarning implements IEitherUseCase<EarningEntity, EarningQuery> {
  final IEarningRepository _iEarningRepository;

  GetEarning(this._iEarningRepository);

  @override
  Future<Either<IFailure, EarningEntity>> call(EarningQuery params) async =>
      _iEarningRepository.getEarning(params);
}
