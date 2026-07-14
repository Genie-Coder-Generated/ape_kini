import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:system_announcement/system_announcement.dart';
import 'package:system_announcement/applications/managers/system_announcement_data_manager.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
import 'package:system_announcement/applications/data/models/system_announcement_form_data.dart';

// SystemAnnouncement save list item state
part 'save_system_announcement_list_state.dart';

// Start SystemAnnouncement Save List Item Cubit from here
class SaveSystemAnnouncementListCubit
    extends Cubit<SaveSystemAnnouncementListState> {
  SaveSystemAnnouncementListCubit({
    required this.systemAnnouncementDataManager,
  }) : super(SaveSystemAnnouncementListInitial());

  final SystemAnnouncementDataManager systemAnnouncementDataManager;

  Future<void> saveSystemAnnouncements(
      {required List<SystemAnnouncementEntity> systemAnnouncements}) async {
    emit(SystemAnnouncementListSaving());

    for (var systemAnnouncementEntity in systemAnnouncements) {
      emit(SystemAnnouncementSaving());

      final SystemAnnouncementFormData systemAnnouncementFormData =
          SystemAnnouncementFormData(
        systemAnnouncementEntity: systemAnnouncementEntity,
      );

      systemAnnouncementDataManager.saveSystemAnnouncementInfo(
          systemAnnouncementFormData: systemAnnouncementFormData);
    }

    emit(SystemAnnouncementListSaved());
  }
}
