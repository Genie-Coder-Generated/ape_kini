part of 'system_announcement_selection_cubit.dart';

abstract class SystemAnnouncementSelectionState extends Equatable {
  const SystemAnnouncementSelectionState();
}

class SystemAnnouncementSelectInitial extends SystemAnnouncementSelectionState {
  @override
  List<Object> get props => [];
}

class SystemAnnouncementSelected extends SystemAnnouncementSelectionState {
  final SystemAnnouncementEntity systemAnnouncementEntity;

  const SystemAnnouncementSelected(this.systemAnnouncementEntity);

  @override
  List<Object> get props => [systemAnnouncementEntity];
}

class SystemAnnouncementUnSelect extends SystemAnnouncementSelectionState {
  @override
  List<Object> get props => [];
}
