import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:notification/domain/entities/notification_entity.dart';
import 'package:notification/domain/repositories/i_repositories/i_notification_repository.dart';
import 'package:notification/applications/data/models/notification_list_query.dart';

class GetStreamAllNotifications
    implements
        IOptionStreamUseCase<List<NotificationEntity>, NotificationListQuery> {
  final INotificationRepository _iNotificationRepository;

  GetStreamAllNotifications(this._iNotificationRepository);

  @override
  Option<Stream<List<NotificationEntity>>> call(NotificationListQuery params) =>
      _iNotificationRepository.getStreamAllNotifications(params);
}
