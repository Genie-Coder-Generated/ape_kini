import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product/view_models/edit_product_cubit/edit_product_cubit.dart';
import 'package:product/view_models/product_selection_cubit/product_selection_cubit.dart';
import 'package:product/domain/entities/product_entity.dart';
import 'package:product/views/widgets/product_edit_form.dart';

class ProductEditScreen extends StatelessWidget {
  const ProductEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductSelectionCubit, ProductSelectionState>(
      builder: (context, state) {
        final ProductEntity? product = _getSelectedProduct(state);

        return WidgetInitializer<ProductEntity?>(
          args: product,
          onInit: (entity) =>
              context.read<EditProductCubit>().initialize(entity),
          // Product Edit Form to Add or Update Product Info
          child: ProductEditForm(product: product),
        );
      },
    );
  }

  ProductEntity? _getSelectedProduct(ProductSelectionState state) {
    return state is ProductSelected ? state.productEntity : null;
  }
}
