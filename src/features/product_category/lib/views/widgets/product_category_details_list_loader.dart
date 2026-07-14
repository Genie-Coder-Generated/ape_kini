import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';
import 'package:product_category/view_models/product_category_list_cubit/product_category_list_cubit.dart';
import 'package:product_category/views/widgets/product_category_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class ProductCategoryDetailsListLoader extends StatelessWidget {
  const ProductCategoryDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCategoryListCubit, ProductCategoryListState>(
        bloc: context.read<ProductCategoryListCubit>()
          ..loadAllProductCategories(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is ProductCategoryListLoaded) {
            final List<ProductCategoryEntity> productCategories =
                state.productCategoryList;
            debugPrint(
                'ProductCategoryList | productCategories length: ${productCategories.length}');

            return ProductCategoryDetailsListBuilder(
                productCategories: productCategories);
          } else if (state is ProductCategoryListLoading) {
            return const BuildLoading();
          } else if (state is ProductCategoryListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(
                title: 'No ProductCategory Available.');
          }
        });
  }
}
