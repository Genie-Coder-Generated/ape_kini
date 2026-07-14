part of 'save_unit_list_cubit.dart';

abstract class SaveUnitListState extends Equatable {
  const SaveUnitListState();
}

class SaveUnitListInitial extends SaveUnitListState {
  @override
  List<Object> get props => [];
}

class UnitSaving extends SaveUnitListState {
  @override
  List<Object?> get props => [];
}

class UnitSaved extends SaveUnitListState {
  final String? unitId;

  const UnitSaved({this.unitId});
  @override
  List<Object?> get props => [unitId];
}

class UnitListSaving extends SaveUnitListState {
  @override
  List<Object?> get props => [];
}

class UnitListSaved extends SaveUnitListState {
  @override
  List<Object?> get props => [];
}

class UnitSavingFailed extends SaveUnitListState {
  final String message;

  const UnitSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class UnitSubmissionFailed extends SaveUnitListState {
  final String message;

  const UnitSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
