import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:favourite_shop/view_models/edit_favourite_shop_cubit/edit_favourite_shop_cubit.dart';
import 'package:favourite_shop/view_models/favourite_shop_selection_cubit/favourite_shop_selection_cubit.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:favourite_shop/views/widgets/favourite_shop_edit_form.dart';

class FavouriteShopEditScreen extends StatelessWidget {
  const FavouriteShopEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavouriteShopSelectionCubit,
        FavouriteShopSelectionState>(
      builder: (context, state) {
        final FavouriteShopEntity? favouriteShop =
            _getSelectedFavouriteShop(state);

        return WidgetInitializer<FavouriteShopEntity?>(
          args: favouriteShop,
          onInit: (entity) =>
              context.read<EditFavouriteShopCubit>().initialize(entity),
          // FavouriteShop Edit Form to Add or Update FavouriteShop Info
          child: FavouriteShopEditForm(favouriteShop: favouriteShop),
        );
      },
    );
  }

  FavouriteShopEntity? _getSelectedFavouriteShop(
      FavouriteShopSelectionState state) {
    return state is FavouriteShopSelected ? state.favouriteShopEntity : null;
  }
}
