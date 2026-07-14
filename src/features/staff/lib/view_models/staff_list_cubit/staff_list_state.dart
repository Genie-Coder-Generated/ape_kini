part of 'staff_list_cubit.dart';

abstract class StaffListState extends Equatable {
  const StaffListState();
}

class StaffListInitial extends StaffListState {
  @override
  List<Object> get props => [];
}

class StaffListLoading extends StaffListState {
  @override
  List<Object?> get props => [];
}

class StaffListEmpty extends StaffListState {
  @override
  List<Object> get props => [];
}

class StaffListLoaded extends StaffListState {
  final List<StaffEntity> staffList;

  const StaffListLoaded({required this.staffList});

  @override
  List<Object> get props => [staffList];
}

class StaffListLoadingFailed extends StaffListState {
  final String message;

  const StaffListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
