import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:rider/domain/entities/rider_entity.dart';
import 'package:rider/applications/data/models/rider_list_query.dart';
import 'package:rider/rider.dart';

// ----- Rider List Cubit state ------
part 'rider_list_state.dart';

// Rider List Cubit
class RiderListCubit extends Cubit<RiderListState> {
  RiderListCubit({required this.getStreamAllRiders})
      : super(RiderListInitial());

  final GetStreamAllRiders getStreamAllRiders;

  // -------- Load Stream Rider List --------
  void loadAllRiders() {
    debugPrint('RiderCubit | loadAllRiders | ');
    getStreamAllRiders.loadStreamData(
      params: RiderListQuery(),
      onLoading: () => emit(RiderListLoading()),
      onEmpty: () => emit(RiderListEmpty()),
      onSuccess: (riderList) => emit(RiderListLoaded(riderList: riderList)),
      onFailed: (message) => emit(RiderListLoadingFailed(message: message)),
    );
  }
}
