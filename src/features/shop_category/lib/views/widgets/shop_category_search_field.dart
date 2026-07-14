import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_category/view_models/shop_category_search_cubit/shop_category_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class ShopCategorySearchField extends StatelessWidget {
  const ShopCategorySearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) =>
            context.read<ShopCategorySearchCubit>().filterShopCategories(txt),
        onTapSuffixIcon: () =>
            context.read<ShopCategorySearchCubit>().filterShopCategories(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
