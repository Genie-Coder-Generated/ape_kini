import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:activity_log/applications/data/models/activity_log_delete_data.dart';
import 'package:activity_log/domain/repositories/i_repositories/i_activity_log_repository.dart';

class DeleteActivityLog implements IEitherUseCase<bool, ActivityLogDeleteData> {
  final IActivityLogRepository _iActivityLogRepository;

  DeleteActivityLog(this._iActivityLogRepository);

  @override
  Future<Either<IFailure, bool>> call(ActivityLogDeleteData params) async =>
      _iActivityLogRepository.deleteActivityLog(params);
}
