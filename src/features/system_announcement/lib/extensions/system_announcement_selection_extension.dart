import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
import 'package:system_announcement/view_models/system_announcement_selection_cubit/system_announcement_selection_cubit.dart';

extension SystemAnnouncementSelectionExtension
    on SystemAnnouncementSelectionCubit {
  SystemAnnouncementEntity? get selectedSystemAnnouncement {
    final state = this.state;
    return state is SystemAnnouncementSelected
        ? state.systemAnnouncementEntity
        : null;
  }
}
