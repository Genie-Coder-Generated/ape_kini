import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';
import 'package:product_sub_category/view_models/product_sub_category_list_cubit/product_sub_category_list_cubit.dart';
import 'package:product_sub_category/views/widgets/product_sub_category_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class ProductSubCategoryDetailsListLoader extends StatelessWidget {
  const ProductSubCategoryDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductSubCategoryListCubit,
            ProductSubCategoryListState>(
        bloc: context.read<ProductSubCategoryListCubit>()
          ..loadAllProductSubCategories(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is ProductSubCategoryListLoaded) {
            final List<ProductSubCategoryEntity> productSubCategories =
                state.productSubCategoryList;
            debugPrint(
                'ProductSubCategoryList | productSubCategories length: ${productSubCategories.length}');

            return ProductSubCategoryDetailsListBuilder(
                productSubCategories: productSubCategories);
          } else if (state is ProductSubCategoryListLoading) {
            return const BuildLoading();
          } else if (state is ProductSubCategoryListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(
                title: 'No ProductSubCategory Available.');
          }
        });
  }
}
