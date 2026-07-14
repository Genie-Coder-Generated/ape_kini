import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:notification/applications/data/models/notification_form_data.dart';
import 'package:notification/domain/repositories/i_repositories/i_notification_repository.dart';

class SaveNotification implements IEitherUseCase<String, NotificationFormData> {
  final INotificationRepository _iNotificationRepository;

  SaveNotification(this._iNotificationRepository);

  @override
  Future<Either<IFailure, String>> call(NotificationFormData params) async =>
      _iNotificationRepository.saveNotification(params);
}
