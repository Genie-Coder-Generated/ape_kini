import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:due/domain/entities/due_entity.dart';
import 'package:due/applications/data/models/due_list_query.dart';
import 'package:due/due.dart';

// ----- Due List Cubit state ------
part 'due_list_state.dart';

// Due List Cubit
class DueListCubit extends Cubit<DueListState> {
  DueListCubit(
      {required this.shopSelectionCubit,
      required this.customerSelectionCubit,
      required this.getStreamAllDues})
      : super(DueListInitial());

  final GetStreamAllDues getStreamAllDues;

  final ShopSelectionCubit shopSelectionCubit;

  final CustomerSelectionCubit customerSelectionCubit;

  // -------- Load Stream Due List --------
  void loadAllDues() {
    String? shopId = getShopId();
    String? customerId = getCustomerId();
    debugPrint('DueCubit | loadAllDues | ');
    getStreamAllDues.loadStreamData(
      params: DueListQuery(
        shopId: shopId,
        customerId: customerId,
      ),
      onLoading: () => emit(DueListLoading()),
      onEmpty: () => emit(DueListEmpty()),
      onSuccess: (dueList) => emit(DueListLoaded(dueList: dueList)),
      onFailed: (message) => emit(DueListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopId() {
    if (shopSelectionCubit.state is ShopSelected) {
      return (shopSelectionCubit.state as ShopSelected).shopEntity.id;
    }
    return null;
  }

  String? getCustomerId() {
    if (customerSelectionCubit.state is CustomerSelected) {
      return (customerSelectionCubit.state as CustomerSelected)
          .customerEntity
          .id;
    }
    return null;
  }
}
