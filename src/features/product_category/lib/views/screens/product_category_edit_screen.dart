import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_category/view_models/edit_product_category_cubit/edit_product_category_cubit.dart';
import 'package:product_category/view_models/product_category_selection_cubit/product_category_selection_cubit.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';
import 'package:product_category/views/widgets/product_category_edit_form.dart';

class ProductCategoryEditScreen extends StatelessWidget {
  const ProductCategoryEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCategorySelectionCubit,
        ProductCategorySelectionState>(
      builder: (context, state) {
        final ProductCategoryEntity? productCategory =
            _getSelectedProductCategory(state);

        return WidgetInitializer<ProductCategoryEntity?>(
          args: productCategory,
          onInit: (entity) =>
              context.read<EditProductCategoryCubit>().initialize(entity),
          // ProductCategory Edit Form to Add or Update ProductCategory Info
          child: ProductCategoryEditForm(productCategory: productCategory),
        );
      },
    );
  }

  ProductCategoryEntity? _getSelectedProductCategory(
      ProductCategorySelectionState state) {
    return state is ProductCategorySelected
        ? state.productCategoryEntity
        : null;
  }
}
