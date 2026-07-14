import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
import 'package:delivery_history/applications/data/models/delivery_history_list_query.dart';
import 'package:delivery_history/delivery_history.dart';

// ----- DeliveryHistory List Cubit state ------
part 'delivery_history_list_state.dart';

// DeliveryHistory List Cubit
class DeliveryHistoryListCubit extends Cubit<DeliveryHistoryListState> {
  DeliveryHistoryListCubit(
      {required this.riderSelectionCubit,
      required this.getStreamAllDeliveryHistories})
      : super(DeliveryHistoryListInitial());

  final GetStreamAllDeliveryHistories getStreamAllDeliveryHistories;

  final RiderSelectionCubit riderSelectionCubit;

  // -------- Load Stream DeliveryHistory List --------
  void loadAllDeliveryHistories() {
    String? riderId = getRiderId();
    debugPrint('DeliveryHistoryCubit | loadAllDeliveryHistories | ');
    getStreamAllDeliveryHistories.loadStreamData(
      params: DeliveryHistoryListQuery(
        riderId: riderId,
      ),
      onLoading: () => emit(DeliveryHistoryListLoading()),
      onEmpty: () => emit(DeliveryHistoryListEmpty()),
      onSuccess: (deliveryHistoryList) => emit(
          DeliveryHistoryListLoaded(deliveryHistoryList: deliveryHistoryList)),
      onFailed: (message) =>
          emit(DeliveryHistoryListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getRiderId() {
    if (riderSelectionCubit.state is RiderSelected) {
      return (riderSelectionCubit.state as RiderSelected).riderEntity.id;
    }
    return null;
  }
}
