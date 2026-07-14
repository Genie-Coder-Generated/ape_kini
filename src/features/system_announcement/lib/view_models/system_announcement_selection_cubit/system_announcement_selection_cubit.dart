import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:system_announcement/constants/system_announcement_router_path_const.dart';

// SystemAnnouncement selection state class
part 'system_announcement_selection_state.dart';

// Start SystemAnnouncement Selection Cubit from here
class SystemAnnouncementSelectionCubit
    extends Cubit<SystemAnnouncementSelectionState> implements Disposable {
  SystemAnnouncementSelectionCubit() : super(SystemAnnouncementSelectInitial());

  void selectSystemAnnouncement(
      {required SystemAnnouncementEntity systemAnnouncementEntity}) {
    debugPrint(
        'SelectSystemAnnouncementCubit | selectSystemAnnouncement | ${systemAnnouncementEntity.toString()}');
    emit(SystemAnnouncementSelected(systemAnnouncementEntity));
  }

  void unSelectSystemAnnouncement() => emit(SystemAnnouncementUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
