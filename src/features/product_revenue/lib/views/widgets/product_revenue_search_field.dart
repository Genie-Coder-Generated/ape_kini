import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_revenue/view_models/product_revenue_search_cubit/product_revenue_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class ProductRevenueSearchField extends StatelessWidget {
  const ProductRevenueSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) => context
            .read<ProductRevenueSearchCubit>()
            .filterProductRevenues(txt),
        onTapSuffixIcon: () =>
            context.read<ProductRevenueSearchCubit>().filterProductRevenues(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
