import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_sub_category/view_models/edit_product_sub_category_cubit/edit_product_sub_category_cubit.dart';
import 'package:product_sub_category/view_models/product_sub_category_selection_cubit/product_sub_category_selection_cubit.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';
import 'package:product_sub_category/views/widgets/product_sub_category_edit_form.dart';

class ProductSubCategoryEditScreen extends StatelessWidget {
  const ProductSubCategoryEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductSubCategorySelectionCubit,
        ProductSubCategorySelectionState>(
      builder: (context, state) {
        final ProductSubCategoryEntity? productSubCategory =
            _getSelectedProductSubCategory(state);

        return WidgetInitializer<ProductSubCategoryEntity?>(
          args: productSubCategory,
          onInit: (entity) =>
              context.read<EditProductSubCategoryCubit>().initialize(entity),
          // ProductSubCategory Edit Form to Add or Update ProductSubCategory Info
          child: ProductSubCategoryEditForm(
              productSubCategory: productSubCategory),
        );
      },
    );
  }

  ProductSubCategoryEntity? _getSelectedProductSubCategory(
      ProductSubCategorySelectionState state) {
    return state is ProductSubCategorySelected
        ? state.productSubCategoryEntity
        : null;
  }
}
