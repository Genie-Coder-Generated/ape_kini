import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:product/domain/entities/product_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:product/constants/product_router_path_const.dart';

// Product selection state class
part 'product_selection_state.dart';

// Start Product Selection Cubit from here
class ProductSelectionCubit extends Cubit<ProductSelectionState>
    implements Disposable {
  ProductSelectionCubit() : super(ProductSelectInitial());

  void selectProduct({required ProductEntity productEntity}) {
    debugPrint(
        'SelectProductCubit | selectProduct | ${productEntity.toString()}');
    emit(ProductSelected(productEntity));
  }

  void unSelectProduct() => emit(ProductUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
