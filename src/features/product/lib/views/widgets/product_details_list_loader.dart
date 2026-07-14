import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:product/domain/entities/product_entity.dart';
import 'package:product/view_models/product_list_cubit/product_list_cubit.dart';
import 'package:product/views/widgets/product_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class ProductDetailsListLoader extends StatelessWidget {
  const ProductDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductListCubit, ProductListState>(
        bloc: context.read<ProductListCubit>()..loadAllProducts(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is ProductListLoaded) {
            final List<ProductEntity> products = state.productList;
            debugPrint('ProductList | products length: ${products.length}');

            return ProductDetailsListBuilder(products: products);
          } else if (state is ProductListLoading) {
            return const BuildLoading();
          } else if (state is ProductListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Product Available.');
          }
        });
  }
}
