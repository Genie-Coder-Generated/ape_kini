import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:activity_log/applications/data/models/activity_log_form_data.dart';
import 'package:activity_log/domain/repositories/i_repositories/i_activity_log_repository.dart';

class UpdateActivityLog implements IEitherUseCase<bool, ActivityLogFormData> {
  final IActivityLogRepository _iActivityLogRepository;

  UpdateActivityLog(this._iActivityLogRepository);

  @override
  Future<Either<IFailure, bool>> call(ActivityLogFormData params) async =>
      _iActivityLogRepository.updateActivityLog(params);
}
