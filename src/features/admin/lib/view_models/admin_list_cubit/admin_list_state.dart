part of 'admin_list_cubit.dart';

abstract class AdminListState extends Equatable {
  const AdminListState();
}

class AdminListInitial extends AdminListState {
  @override
  List<Object> get props => [];
}

class AdminListLoading extends AdminListState {
  @override
  List<Object?> get props => [];
}

class AdminListEmpty extends AdminListState {
  @override
  List<Object> get props => [];
}

class AdminListLoaded extends AdminListState {
  final List<AdminEntity> adminList;

  const AdminListLoaded({required this.adminList});

  @override
  List<Object> get props => [adminList];
}

class AdminListLoadingFailed extends AdminListState {
  final String message;

  const AdminListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
