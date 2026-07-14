import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:favourite_shop/view_models/favourite_shop_search_cubit/favourite_shop_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class FavouriteShopSearchField extends StatelessWidget {
  const FavouriteShopSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) =>
            context.read<FavouriteShopSearchCubit>().filterFavouriteShops(txt),
        onTapSuffixIcon: () =>
            context.read<FavouriteShopSearchCubit>().filterFavouriteShops(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
