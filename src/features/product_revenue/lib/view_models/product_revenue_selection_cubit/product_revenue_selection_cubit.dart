import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:product_revenue/constants/product_revenue_router_path_const.dart';

// ProductRevenue selection state class
part 'product_revenue_selection_state.dart';

// Start ProductRevenue Selection Cubit from here
class ProductRevenueSelectionCubit extends Cubit<ProductRevenueSelectionState>
    implements Disposable {
  ProductRevenueSelectionCubit() : super(ProductRevenueSelectInitial());

  void selectProductRevenue(
      {required ProductRevenueEntity productRevenueEntity}) {
    debugPrint(
        'SelectProductRevenueCubit | selectProductRevenue | ${productRevenueEntity.toString()}');
    emit(ProductRevenueSelected(productRevenueEntity));
  }

  void unSelectProductRevenue() => emit(ProductRevenueUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
