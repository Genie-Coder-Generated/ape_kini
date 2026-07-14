part of 'rider_list_cubit.dart';

abstract class RiderListState extends Equatable {
  const RiderListState();
}

class RiderListInitial extends RiderListState {
  @override
  List<Object> get props => [];
}

class RiderListLoading extends RiderListState {
  @override
  List<Object?> get props => [];
}

class RiderListEmpty extends RiderListState {
  @override
  List<Object> get props => [];
}

class RiderListLoaded extends RiderListState {
  final List<RiderEntity> riderList;

  const RiderListLoaded({required this.riderList});

  @override
  List<Object> get props => [riderList];
}

class RiderListLoadingFailed extends RiderListState {
  final String message;

  const RiderListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
