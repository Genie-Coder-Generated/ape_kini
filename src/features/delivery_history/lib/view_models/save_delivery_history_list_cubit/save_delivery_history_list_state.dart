part of 'save_delivery_history_list_cubit.dart';

abstract class SaveDeliveryHistoryListState extends Equatable {
  const SaveDeliveryHistoryListState();
}

class SaveDeliveryHistoryListInitial extends SaveDeliveryHistoryListState {
  @override
  List<Object> get props => [];
}

class DeliveryHistorySaving extends SaveDeliveryHistoryListState {
  @override
  List<Object?> get props => [];
}

class DeliveryHistorySaved extends SaveDeliveryHistoryListState {
  final String? deliveryHistoryId;

  const DeliveryHistorySaved({this.deliveryHistoryId});
  @override
  List<Object?> get props => [deliveryHistoryId];
}

class DeliveryHistoryListSaving extends SaveDeliveryHistoryListState {
  @override
  List<Object?> get props => [];
}

class DeliveryHistoryListSaved extends SaveDeliveryHistoryListState {
  @override
  List<Object?> get props => [];
}

class DeliveryHistorySavingFailed extends SaveDeliveryHistoryListState {
  final String message;

  const DeliveryHistorySavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class DeliveryHistorySubmissionFailed extends SaveDeliveryHistoryListState {
  final String message;

  const DeliveryHistorySubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
