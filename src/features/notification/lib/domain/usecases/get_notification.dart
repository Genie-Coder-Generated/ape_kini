import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:notification/domain/entities/notification_entity.dart';
import 'package:notification/domain/repositories/i_repositories/i_notification_repository.dart';
import 'package:notification/applications/data/models/notification_query.dart';

class GetNotification
    implements IEitherUseCase<NotificationEntity, NotificationQuery> {
  final INotificationRepository _iNotificationRepository;

  GetNotification(this._iNotificationRepository);

  @override
  Future<Either<IFailure, NotificationEntity>> call(
          NotificationQuery params) async =>
      _iNotificationRepository.getNotification(params);
}
