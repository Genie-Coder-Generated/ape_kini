import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:product_revenue/product_revenue.dart';
import 'package:product_revenue/utils/search_product_revenues.dart';

part 'product_revenue_search_state.dart';

class ProductRevenueSearchCubit extends Cubit<ProductRevenueSearchState> {
  ProductRevenueSearchCubit({required this.productRevenueListCubit})
      : super(ProductRevenueSearchInitial());

  final ProductRevenueListCubit productRevenueListCubit;

  Future<void> filterProductRevenues(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint(
        'ProductRevenueSearchCubit | filterProductRevenues | query: $query');

    // Check if the ProductRevenue list is available in the ProductRevenueListLoaded state
    if (productRevenueListCubit.state is ProductRevenueListLoaded) {
      final List<ProductRevenueEntity> allProductRevenues =
          (productRevenueListCubit.state as ProductRevenueListLoaded)
              .productRevenueList;

      // Perform the search
      final productRevenueSearchList = searchProductRevenues(
          allProductRevenues: allProductRevenues, query: query);

      emit(ProductRevenueSearchListLoaded(
          productRevenueSearchList: productRevenueSearchList));
    }
  }
}
