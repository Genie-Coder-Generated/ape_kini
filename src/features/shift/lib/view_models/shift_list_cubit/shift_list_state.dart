part of 'shift_list_cubit.dart';

abstract class ShiftListState extends Equatable {
  const ShiftListState();
}

class ShiftListInitial extends ShiftListState {
  @override
  List<Object> get props => [];
}

class ShiftListLoading extends ShiftListState {
  @override
  List<Object?> get props => [];
}

class ShiftListEmpty extends ShiftListState {
  @override
  List<Object> get props => [];
}

class ShiftListLoaded extends ShiftListState {
  final List<ShiftEntity> shiftList;

  const ShiftListLoaded({required this.shiftList});

  @override
  List<Object> get props => [shiftList];
}

class ShiftListLoadingFailed extends ShiftListState {
  final String message;

  const ShiftListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
