import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';
import 'package:shop_category/view_models/shop_category_list_cubit/shop_category_list_cubit.dart';
import 'package:shop_category/view_models/shop_category_search_cubit/shop_category_search_cubit.dart';
import 'package:shop_category/views/widgets/shop_category_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class ShopCategoryListLoader extends StatelessWidget {
  const ShopCategoryListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopCategorySearchCubit, ShopCategorySearchState>(
      builder: (context, searchState) {
        // Check if there is an active search query
        if (searchState is ShopCategorySearchListLoaded &&
            searchState.shopCategorySearchList.isNotEmpty) {
          return ShopCategoryListBuilder(
              shopCategories: searchState.shopCategorySearchList);
        }
        return RefreshIndicator(
          onRefresh: () =>
              context.read<ShopCategoryListCubit>().loadAllShopCategories(),
          child: BlocBuilder<ShopCategoryListCubit, ShopCategoryListState>(
              bloc: context.read<ShopCategoryListCubit>()
                ..loadAllShopCategories(),
              buildWhen: (previous, current) =>
                  previous != current && current is ShopCategoryListLoaded,
              builder: (context, state) {
                if (state is ShopCategoryListLoaded) {
                  final List<ShopCategoryEntity> shopCategories =
                      state.shopCategoryList;
                  debugPrint(
                      'ShopCategoryList | shopCategories length: ${shopCategories.length}');

                  return ShopCategoryListBuilder(
                      shopCategories: shopCategories);
                } else if (state is ShopCategoryListLoading) {
                  return const BuildLoading();
                } else if (state is ShopCategoryListLoadingFailed) {
                  return ErrorMsgBuilder(title: state.message);
                } else {
                  return const StateMessageBuilder(
                      title: 'No ShopCategory Available.');
                }
              }),
        );
      },
    );
  }
}
