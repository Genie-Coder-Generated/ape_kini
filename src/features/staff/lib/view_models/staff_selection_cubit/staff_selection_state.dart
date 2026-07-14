part of 'staff_selection_cubit.dart';

abstract class StaffSelectionState extends Equatable {
  const StaffSelectionState();
}

class StaffSelectInitial extends StaffSelectionState {
  @override
  List<Object> get props => [];
}

class StaffSelected extends StaffSelectionState {
  final StaffEntity staffEntity;

  const StaffSelected(this.staffEntity);

  @override
  List<Object> get props => [staffEntity];
}

class StaffUnSelect extends StaffSelectionState {
  @override
  List<Object> get props => [];
}
