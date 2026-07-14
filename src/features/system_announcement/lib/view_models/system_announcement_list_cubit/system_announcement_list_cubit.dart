import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
import 'package:system_announcement/applications/data/models/system_announcement_list_query.dart';
import 'package:system_announcement/system_announcement.dart';

// ----- SystemAnnouncement List Cubit state ------
part 'system_announcement_list_state.dart';

// SystemAnnouncement List Cubit
class SystemAnnouncementListCubit extends Cubit<SystemAnnouncementListState> {
  SystemAnnouncementListCubit({required this.getStreamAllSystemAnnouncements})
      : super(SystemAnnouncementListInitial());

  final GetStreamAllSystemAnnouncements getStreamAllSystemAnnouncements;

  // -------- Load Stream SystemAnnouncement List --------
  void loadAllSystemAnnouncements() {
    debugPrint('SystemAnnouncementCubit | loadAllSystemAnnouncements | ');
    getStreamAllSystemAnnouncements.loadStreamData(
      params: SystemAnnouncementListQuery(),
      onLoading: () => emit(SystemAnnouncementListLoading()),
      onEmpty: () => emit(SystemAnnouncementListEmpty()),
      onSuccess: (systemAnnouncementList) => emit(SystemAnnouncementListLoaded(
          systemAnnouncementList: systemAnnouncementList)),
      onFailed: (message) =>
          emit(SystemAnnouncementListLoadingFailed(message: message)),
    );
  }
}
