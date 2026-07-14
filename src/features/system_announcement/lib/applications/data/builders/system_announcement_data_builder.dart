import 'package:system_announcement/applications/data/models/system_announcement_delete_data.dart';
import 'package:system_announcement/applications/data/models/system_announcement_form_data.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';

import 'i_builder/i_system_announcement_data_builder.dart';

class SystemAnnouncementDataBuilder implements ISystemAnnouncementDataBuilder {
  const SystemAnnouncementDataBuilder();

  @override
  SystemAnnouncementFormData? buildFormData({
    required SystemAnnouncementEntity? systemAnnouncementEntity,
  }) {
    if (systemAnnouncementEntity == null) {
      return null;
    }

    return SystemAnnouncementFormData(
      systemAnnouncementEntity: systemAnnouncementEntity,
    );
  }

  @override
  SystemAnnouncementDeleteData? buildDeleteData({
    required String? systemAnnouncementId,
  }) {
    if (systemAnnouncementId == null) {
      return null;
    }

    return SystemAnnouncementDeleteData(
      systemAnnouncementId: systemAnnouncementId,
    );
  }
}
