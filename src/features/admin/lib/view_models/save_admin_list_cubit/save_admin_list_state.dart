part of 'save_admin_list_cubit.dart';

abstract class SaveAdminListState extends Equatable {
  const SaveAdminListState();
}

class SaveAdminListInitial extends SaveAdminListState {
  @override
  List<Object> get props => [];
}

class AdminSaving extends SaveAdminListState {
  @override
  List<Object?> get props => [];
}

class AdminSaved extends SaveAdminListState {
  final String? adminId;

  const AdminSaved({this.adminId});
  @override
  List<Object?> get props => [adminId];
}

class AdminListSaving extends SaveAdminListState {
  @override
  List<Object?> get props => [];
}

class AdminListSaved extends SaveAdminListState {
  @override
  List<Object?> get props => [];
}

class AdminSavingFailed extends SaveAdminListState {
  final String message;

  const AdminSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class AdminSubmissionFailed extends SaveAdminListState {
  final String message;

  const AdminSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
