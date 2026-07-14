part of 'unit_list_cubit.dart';

abstract class UnitListState extends Equatable {
  const UnitListState();
}

class UnitListInitial extends UnitListState {
  @override
  List<Object> get props => [];
}

class UnitListLoading extends UnitListState {
  @override
  List<Object?> get props => [];
}

class UnitListEmpty extends UnitListState {
  @override
  List<Object> get props => [];
}

class UnitListLoaded extends UnitListState {
  final List<UnitEntity> unitList;

  const UnitListLoaded({required this.unitList});

  @override
  List<Object> get props => [unitList];
}

class UnitListLoadingFailed extends UnitListState {
  final String message;

  const UnitListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
