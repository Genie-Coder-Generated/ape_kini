part of 'system_announcement_list_cubit.dart';

abstract class SystemAnnouncementListState extends Equatable {
  const SystemAnnouncementListState();
}

class SystemAnnouncementListInitial extends SystemAnnouncementListState {
  @override
  List<Object> get props => [];
}

class SystemAnnouncementListLoading extends SystemAnnouncementListState {
  @override
  List<Object?> get props => [];
}

class SystemAnnouncementListEmpty extends SystemAnnouncementListState {
  @override
  List<Object> get props => [];
}

class SystemAnnouncementListLoaded extends SystemAnnouncementListState {
  final List<SystemAnnouncementEntity> systemAnnouncementList;

  const SystemAnnouncementListLoaded({required this.systemAnnouncementList});

  @override
  List<Object> get props => [systemAnnouncementList];
}

class SystemAnnouncementListLoadingFailed extends SystemAnnouncementListState {
  final String message;

  const SystemAnnouncementListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
