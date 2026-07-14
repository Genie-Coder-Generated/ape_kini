import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:rider/domain/entities/rider_entity.dart';
import 'package:rider/domain/repositories/i_repositories/i_rider_repository.dart';
import 'package:rider/applications/data/models/rider_query.dart';

class GetRider implements IEitherUseCase<RiderEntity, RiderQuery> {
  final IRiderRepository _iRiderRepository;

  GetRider(this._iRiderRepository);

  @override
  Future<Either<IFailure, RiderEntity>> call(RiderQuery params) async =>
      _iRiderRepository.getRider(params);
}
