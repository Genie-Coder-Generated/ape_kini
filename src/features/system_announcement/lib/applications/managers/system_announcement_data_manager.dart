import 'package:system_announcement/applications/data/models/system_announcement_delete_data.dart';
import 'package:system_announcement/applications/data/models/system_announcement_form_data.dart';
import 'package:system_announcement/constants/system_announcement_txt_const.dart';
import 'package:system_announcement/domain/usecases/delete_system_announcement.dart';
import 'package:system_announcement/domain/usecases/save_system_announcement.dart';
import 'package:system_announcement/domain/usecases/update_system_announcement.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class SystemAnnouncementDataManager {
  final SaveSystemAnnouncement saveSystemAnnouncement;
  final UpdateSystemAnnouncement updateSystemAnnouncement;
  final DeleteSystemAnnouncement deleteSystemAnnouncement;

  SystemAnnouncementDataManager({
    required this.saveSystemAnnouncement,
    required this.updateSystemAnnouncement,
    required this.deleteSystemAnnouncement,
  });

  Future<String?> saveSystemAnnouncementInfo({
    required SystemAnnouncementFormData systemAnnouncementFormData,
  }) async {
    final Either<IFailure, String> eitherResponse =
        await saveSystemAnnouncement(
      systemAnnouncementFormData,
    );

    return eitherResponse.handleReport(
      successMsg:
          SystemAnnouncementTxtConst.systemAnnouncementSavedSuccessfully,
    );
  }

  Future<void> updateSystemAnnouncementInfo({
    required SystemAnnouncementFormData systemAnnouncementFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse =
        await updateSystemAnnouncement(
      systemAnnouncementFormData,
    );

    eitherResponse.handleReport(
      successMsg:
          SystemAnnouncementTxtConst.systemAnnouncementUpdatedSuccessfully,
    );
  }

  Future<void> deleteSystemAnnouncementInfo({
    required SystemAnnouncementDeleteData systemAnnouncementDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse =
        await deleteSystemAnnouncement(
      systemAnnouncementDeleteData,
    );

    eitherResponse.handleReport(
      successMsg:
          SystemAnnouncementTxtConst.systemAnnouncementDeletedSuccessfully,
    );
  }
}
