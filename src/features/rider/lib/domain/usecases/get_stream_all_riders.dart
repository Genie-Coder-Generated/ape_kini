import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:rider/domain/entities/rider_entity.dart';
import 'package:rider/domain/repositories/i_repositories/i_rider_repository.dart';
import 'package:rider/applications/data/models/rider_list_query.dart';

class GetStreamAllRiders
    implements IOptionStreamUseCase<List<RiderEntity>, RiderListQuery> {
  final IRiderRepository _iRiderRepository;

  GetStreamAllRiders(this._iRiderRepository);

  @override
  Option<Stream<List<RiderEntity>>> call(RiderListQuery params) =>
      _iRiderRepository.getStreamAllRiders(params);
}
