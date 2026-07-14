import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:notification/applications/data/models/notification_form_data.dart';
import 'package:notification/domain/repositories/i_repositories/i_notification_repository.dart';

class UpdateNotification implements IEitherUseCase<bool, NotificationFormData> {
  final INotificationRepository _iNotificationRepository;

  UpdateNotification(this._iNotificationRepository);

  @override
  Future<Either<IFailure, bool>> call(NotificationFormData params) async =>
      _iNotificationRepository.updateNotification(params);
}
