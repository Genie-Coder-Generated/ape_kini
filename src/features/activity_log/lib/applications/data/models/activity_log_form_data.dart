import 'package:equatable/equatable.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';

class ActivityLogFormData extends Equatable {
  final ActivityLogEntity activityLogEntity;

  const ActivityLogFormData({
    required this.activityLogEntity,
  });

  @override
  List<Object?> get props => [
        activityLogEntity,
      ];
}
