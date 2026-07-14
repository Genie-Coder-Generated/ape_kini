import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:staff/domain/entities/staff_entity.dart';
import 'package:staff/applications/data/models/staff_list_query.dart';
import 'package:staff/staff.dart';

// ----- Staff List Cubit state ------
part 'staff_list_state.dart';

// Staff List Cubit
class StaffListCubit extends Cubit<StaffListState> {
  StaffListCubit(
      {required this.shopSelectionCubit, required this.getStreamAllStaffs})
      : super(StaffListInitial());

  final GetStreamAllStaffs getStreamAllStaffs;

  final ShopSelectionCubit shopSelectionCubit;

  // -------- Load Stream Staff List --------
  void loadAllStaffs() {
    String? shopId = getShopId();
    debugPrint('StaffCubit | loadAllStaffs | ');
    getStreamAllStaffs.loadStreamData(
      params: StaffListQuery(
        shopId: shopId,
      ),
      onLoading: () => emit(StaffListLoading()),
      onEmpty: () => emit(StaffListEmpty()),
      onSuccess: (staffList) => emit(StaffListLoaded(staffList: staffList)),
      onFailed: (message) => emit(StaffListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopId() {
    if (shopSelectionCubit.state is ShopSelected) {
      return (shopSelectionCubit.state as ShopSelected).shopEntity.id;
    }
    return null;
  }
}
