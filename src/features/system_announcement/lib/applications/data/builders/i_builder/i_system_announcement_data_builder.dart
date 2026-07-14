import 'package:system_announcement/applications/data/models/system_announcement_delete_data.dart';
import 'package:system_announcement/applications/data/models/system_announcement_form_data.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';

abstract class ISystemAnnouncementDataBuilder {
  /// Builds form data for saving or updating
  SystemAnnouncementFormData? buildFormData({
    required SystemAnnouncementEntity? systemAnnouncementEntity,
  });

  /// Builds delete request data
  SystemAnnouncementDeleteData? buildDeleteData({
    required String? systemAnnouncementId,
  });
}
