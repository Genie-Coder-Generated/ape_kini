import 'package:notification/domain/entities/notification_entity.dart';
import 'package:notification/view_models/notification_selection_cubit/notification_selection_cubit.dart';

extension NotificationSelectionExtension on NotificationSelectionCubit {
  NotificationEntity? get selectedNotification {
    final state = this.state;
    return state is NotificationSelected ? state.notificationEntity : null;
  }
}
