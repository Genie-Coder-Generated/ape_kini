import 'package:equatable/equatable.dart';

class ActivityLogQuery extends Equatable {
  final String? activityLogId;

  const ActivityLogQuery({
    this.activityLogId,
  });

  @override
  List<Object?> get props => [
        activityLogId,
      ];
}
