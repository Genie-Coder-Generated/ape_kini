import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
import 'package:product_revenue/view_models/product_revenue_list_cubit/product_revenue_list_cubit.dart';
import 'package:product_revenue/views/widgets/product_revenue_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class ProductRevenueDetailsListLoader extends StatelessWidget {
  const ProductRevenueDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () =>
          context.read<ProductRevenueListCubit>().loadAllProductRevenues(),
      child: BlocBuilder<ProductRevenueListCubit, ProductRevenueListState>(
          bloc: context.read<ProductRevenueListCubit>()
            ..loadAllProductRevenues(),
          buildWhen: (previous, current) => previous != current,
          builder: (context, state) {
            if (state is ProductRevenueListLoaded) {
              final List<ProductRevenueEntity> productRevenues =
                  state.productRevenueList;
              debugPrint(
                  'ProductRevenueList | productRevenues length: ${productRevenues.length}');

              return ProductRevenueDetailsListBuilder(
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
  }
}
