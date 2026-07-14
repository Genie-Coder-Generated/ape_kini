import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/view_models/shop_search_cubit/shop_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class ShopSearchField extends StatelessWidget {
  const ShopSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) =>
            context.read<ShopSearchCubit>().filterShops(txt),
        onTapSuffixIcon: () => context.read<ShopSearchCubit>().filterShops(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
