import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_category/view_models/edit_shop_category_cubit/edit_shop_category_cubit.dart';
import 'package:shop_category/view_models/shop_category_selection_cubit/shop_category_selection_cubit.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';
import 'package:shop_category/views/widgets/shop_category_edit_form.dart';

class ShopCategoryEditScreen extends StatelessWidget {
  const ShopCategoryEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopCategorySelectionCubit, ShopCategorySelectionState>(
      builder: (context, state) {
        final ShopCategoryEntity? shopCategory =
            _getSelectedShopCategory(state);

        return WidgetInitializer<ShopCategoryEntity?>(
          args: shopCategory,
          onInit: (entity) =>
              context.read<EditShopCategoryCubit>().initialize(entity),
          // ShopCategory Edit Form to Add or Update ShopCategory Info
          child: ShopCategoryEditForm(shopCategory: shopCategory),
        );
      },
    );
  }

  ShopCategoryEntity? _getSelectedShopCategory(
      ShopCategorySelectionState state) {
    return state is ShopCategorySelected ? state.shopCategoryEntity : null;
  }
}
