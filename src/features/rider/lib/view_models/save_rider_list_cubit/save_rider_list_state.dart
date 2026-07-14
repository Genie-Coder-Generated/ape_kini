part of 'save_rider_list_cubit.dart';

abstract class SaveRiderListState extends Equatable {
  const SaveRiderListState();
}

class SaveRiderListInitial extends SaveRiderListState {
  @override
  List<Object> get props => [];
}

class RiderSaving extends SaveRiderListState {
  @override
  List<Object?> get props => [];
}

class RiderSaved extends SaveRiderListState {
  final String? riderId;

  const RiderSaved({this.riderId});
  @override
  List<Object?> get props => [riderId];
}

class RiderListSaving extends SaveRiderListState {
  @override
  List<Object?> get props => [];
}

class RiderListSaved extends SaveRiderListState {
  @override
  List<Object?> get props => [];
}

class RiderSavingFailed extends SaveRiderListState {
  final String message;

  const RiderSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class RiderSubmissionFailed extends SaveRiderListState {
  final String message;

  const RiderSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
