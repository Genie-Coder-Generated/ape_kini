import 'package:equatable/equatable.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';

class SystemAnnouncementFormData extends Equatable {
  final SystemAnnouncementEntity systemAnnouncementEntity;

  const SystemAnnouncementFormData({
    required this.systemAnnouncementEntity,
  });

  @override
  List<Object?> get props => [
        systemAnnouncementEntity,
      ];
}
