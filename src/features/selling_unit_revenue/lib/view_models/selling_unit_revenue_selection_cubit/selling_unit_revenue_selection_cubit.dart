import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:selling_unit_revenue/constants/selling_unit_revenue_router_path_const.dart';

// SellingUnitRevenue selection state class
part 'selling_unit_revenue_selection_state.dart';

// Start SellingUnitRevenue Selection Cubit from here
class SellingUnitRevenueSelectionCubit
    extends Cubit<SellingUnitRevenueSelectionState> implements Disposable {
  SellingUnitRevenueSelectionCubit() : super(SellingUnitRevenueSelectInitial());

  void selectSellingUnitRevenue(
      {required SellingUnitRevenueEntity sellingUnitRevenueEntity}) {
    debugPrint(
        'SelectSellingUnitRevenueCubit | selectSellingUnitRevenue | ${sellingUnitRevenueEntity.toString()}');
    emit(SellingUnitRevenueSelected(sellingUnitRevenueEntity));
  }

  void unSelectSellingUnitRevenue() => emit(SellingUnitRevenueUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
