import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:notification/applications/data/models/notification_delete_data.dart';
import 'package:notification/domain/repositories/i_repositories/i_notification_repository.dart';

class DeleteNotification
    implements IEitherUseCase<bool, NotificationDeleteData> {
  final INotificationRepository _iNotificationRepository;

  DeleteNotification(this._iNotificationRepository);

  @override
  Future<Either<IFailure, bool>> call(NotificationDeleteData params) async =>
      _iNotificationRepository.deleteNotification(params);
}
