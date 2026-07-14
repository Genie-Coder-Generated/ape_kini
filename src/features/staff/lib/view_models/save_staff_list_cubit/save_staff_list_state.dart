part of 'save_staff_list_cubit.dart';

abstract class SaveStaffListState extends Equatable {
  const SaveStaffListState();
}

class SaveStaffListInitial extends SaveStaffListState {
  @override
  List<Object> get props => [];
}

class StaffSaving extends SaveStaffListState {
  @override
  List<Object?> get props => [];
}

class StaffSaved extends SaveStaffListState {
  final String? staffId;

  const StaffSaved({this.staffId});
  @override
  List<Object?> get props => [staffId];
}

class StaffListSaving extends SaveStaffListState {
  @override
  List<Object?> get props => [];
}

class StaffListSaved extends SaveStaffListState {
  @override
  List<Object?> get props => [];
}

class StaffSavingFailed extends SaveStaffListState {
  final String message;

  const StaffSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class StaffSubmissionFailed extends SaveStaffListState {
  final String message;

  const StaffSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
