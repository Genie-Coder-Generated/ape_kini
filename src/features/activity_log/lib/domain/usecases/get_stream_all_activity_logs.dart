import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';
import 'package:activity_log/domain/repositories/i_repositories/i_activity_log_repository.dart';
import 'package:activity_log/applications/data/models/activity_log_list_query.dart';

class GetStreamAllActivityLogs
    implements
        IOptionStreamUseCase<List<ActivityLogEntity>, ActivityLogListQuery> {
  final IActivityLogRepository _iActivityLogRepository;

  GetStreamAllActivityLogs(this._iActivityLogRepository);

  @override
  Option<Stream<List<ActivityLogEntity>>> call(ActivityLogListQuery params) =>
      _iActivityLogRepository.getStreamAllActivityLogs(params);
}
