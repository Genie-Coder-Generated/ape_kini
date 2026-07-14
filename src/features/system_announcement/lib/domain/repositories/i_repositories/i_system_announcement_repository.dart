import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:system_announcement/applications/data/models/system_announcement_form_data.dart';
import 'package:system_announcement/applications/data/models/system_announcement_delete_data.dart';
import 'package:system_announcement/applications/data/models/system_announcement_list_query.dart';
import 'package:system_announcement/applications/data/models/system_announcement_query.dart';

import '../../entities/system_announcement_entity.dart';

abstract class ISystemAnnouncementRepository {
  Future<Either<IFailure, String>> saveSystemAnnouncement(
      SystemAnnouncementFormData systemAnnouncementFormData);
  Future<Either<IFailure, bool>> updateSystemAnnouncement(
      SystemAnnouncementFormData systemAnnouncementFormData);
  Future<Either<IFailure, bool>> deleteSystemAnnouncement(
      SystemAnnouncementDeleteData systemAnnouncementDeleteData);
  Future<Either<IFailure, SystemAnnouncementEntity>> getSystemAnnouncement(
      SystemAnnouncementQuery systemAnnouncementQuery);

  Option<Stream<List<SystemAnnouncementEntity>>>
      getStreamAllSystemAnnouncements(
          SystemAnnouncementListQuery systemAnnouncementListQuery);
}
