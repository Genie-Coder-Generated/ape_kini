import 'package:equatable/equatable.dart';

class ActivityLogDeleteData extends Equatable {
  final String activityLogId;

  final String? imgUrl;

  const ActivityLogDeleteData({required this.activityLogId, this.imgUrl});

  @override
  List<Object?> get props => [activityLogId, imgUrl];
}
