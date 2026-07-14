part of 'save_shift_list_cubit.dart';

abstract class SaveShiftListState extends Equatable {
  const SaveShiftListState();
}

class SaveShiftListInitial extends SaveShiftListState {
  @override
  List<Object> get props => [];
}

class ShiftSaving extends SaveShiftListState {
  @override
  List<Object?> get props => [];
}

class ShiftSaved extends SaveShiftListState {
  final String? shiftId;

  const ShiftSaved({this.shiftId});
  @override
  List<Object?> get props => [shiftId];
}

class ShiftListSaving extends SaveShiftListState {
  @override
  List<Object?> get props => [];
}

class ShiftListSaved extends SaveShiftListState {
  @override
  List<Object?> get props => [];
}

class ShiftSavingFailed extends SaveShiftListState {
  final String message;

  const ShiftSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class ShiftSubmissionFailed extends SaveShiftListState {
  final String message;

  const ShiftSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
