import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
import 'package:product_revenue/view_models/product_revenue_list_cubit/product_revenue_list_cubit.dart';
import 'package:product_revenue/view_models/product_revenue_search_cubit/product_revenue_search_cubit.dart';
import 'package:product_revenue/views/widgets/product_revenue_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class ProductRevenueListLoader extends StatelessWidget {
  const ProductRevenueListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductRevenueSearchCubit, ProductRevenueSearchState>(
      builder: (context, searchState) {
        // Check if there is an active search query
        if (searchState is ProductRevenueSearchListLoaded &&
            searchState.productRevenueSearchList.isNotEmpty) {
          return ProductRevenueListBuilder(
              productRevenues: searchState.productRevenueSearchList);
        }
        return RefreshIndicator(
          onRefresh: () =>
              context.read<ProductRevenueListCubit>().loadAllProductRevenues(),
          child: BlocBuilder<ProductRevenueListCubit, ProductRevenueListState>(
              bloc: context.read<ProductRevenueListCubit>()
                ..loadAllProductRevenues(),
              buildWhen: (previous, current) =>
                  previous != current && current is ProductRevenueListLoaded,
              builder: (context, state) {
                if (state is ProductRevenueListLoaded) {
                  final List<ProductRevenueEntity> productRevenues =
                      state.productRevenueList;
                  debugPrint(
                      'ProductRevenueList | productRevenues length: ${productRevenues.length}');

                  return ProductRevenueListBuilder(
                      productRevenues: productRevenues);
                } else if (state is ProductRevenueListLoading) {
                  return const BuildLoading();
                } else if (state is ProductRevenueListLoadingFailed) {
                  return ErrorMsgBuilder(title: state.message);
                } else {
                  return const StateMessageBuilder(
                      title: 'No ProductRevenue Available.');
                }
              }),
        );
      },
    );
  }
}
