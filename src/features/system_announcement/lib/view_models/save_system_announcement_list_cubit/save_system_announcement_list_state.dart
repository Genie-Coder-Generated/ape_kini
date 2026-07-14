part of 'save_system_announcement_list_cubit.dart';

abstract class SaveSystemAnnouncementListState extends Equatable {
  const SaveSystemAnnouncementListState();
}

class SaveSystemAnnouncementListInitial
    extends SaveSystemAnnouncementListState {
  @override
  List<Object> get props => [];
}

class SystemAnnouncementSaving extends SaveSystemAnnouncementListState {
  @override
  List<Object?> get props => [];
}

class SystemAnnouncementSaved extends SaveSystemAnnouncementListState {
  final String? systemAnnouncementId;

  const SystemAnnouncementSaved({this.systemAnnouncementId});
  @override
  List<Object?> get props => [systemAnnouncementId];
}

class SystemAnnouncementListSaving extends SaveSystemAnnouncementListState {
  @override
  List<Object?> get props => [];
}

class SystemAnnouncementListSaved extends SaveSystemAnnouncementListState {
  @override
  List<Object?> get props => [];
}

class SystemAnnouncementSavingFailed extends SaveSystemAnnouncementListState {
  final String message;

  const SystemAnnouncementSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class SystemAnnouncementSubmissionFailed
    extends SaveSystemAnnouncementListState {
  final String message;

  const SystemAnnouncementSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
