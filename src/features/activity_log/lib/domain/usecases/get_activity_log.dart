import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';
import 'package:activity_log/domain/repositories/i_repositories/i_activity_log_repository.dart';
import 'package:activity_log/applications/data/models/activity_log_query.dart';

class GetActivityLog
    implements IEitherUseCase<ActivityLogEntity, ActivityLogQuery> {
  final IActivityLogRepository _iActivityLogRepository;

  GetActivityLog(this._iActivityLogRepository);

  @override
  Future<Either<IFailure, ActivityLogEntity>> call(
          ActivityLogQuery params) async =>
      _iActivityLogRepository.getActivityLog(params);
}
