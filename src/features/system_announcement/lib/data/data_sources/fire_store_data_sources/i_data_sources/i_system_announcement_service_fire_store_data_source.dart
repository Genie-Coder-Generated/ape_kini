import 'package:system_announcement/data/models/system_announcement_model.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';

abstract class ISystemAnnouncementServiceFireStoreDataSource {
  Future<String?> saveSystemAnnouncement({
    required SystemAnnouncementModel systemAnnouncement,
  });

  Future<bool> updateSystemAnnouncement({
    required SystemAnnouncementModel systemAnnouncement,
  });

  Future<bool> deleteSystemAnnouncement({
    required String systemAnnouncementId,
  });

  Future<SystemAnnouncementEntity?> getSystemAnnouncement({
    required String systemAnnouncementId,
  });

  Stream<List<SystemAnnouncementEntity>>? getStreamAllSystemAnnouncements();
}
