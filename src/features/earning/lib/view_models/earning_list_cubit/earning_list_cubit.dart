import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:earning/domain/entities/earning_entity.dart';
import 'package:earning/applications/data/models/earning_list_query.dart';
import 'package:earning/earning.dart';

// ----- Earning List Cubit state ------
part 'earning_list_state.dart';

// Earning List Cubit
class EarningListCubit extends Cubit<EarningListState> {
  EarningListCubit(
      {required this.riderSelectionCubit, required this.getStreamAllEarnings})
      : super(EarningListInitial());

  final GetStreamAllEarnings getStreamAllEarnings;

  final RiderSelectionCubit riderSelectionCubit;

  // -------- Load Stream Earning List --------
  void loadAllEarnings() {
    String? riderId = getRiderId();
    debugPrint('EarningCubit | loadAllEarnings | ');
    getStreamAllEarnings.loadStreamData(
      params: EarningListQuery(
        riderId: riderId,
      ),
      onLoading: () => emit(EarningListLoading()),
      onEmpty: () => emit(EarningListEmpty()),
      onSuccess: (earningList) =>
          emit(EarningListLoaded(earningList: earningList)),
      onFailed: (message) => emit(EarningListLoadingFailed(message: message)),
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
