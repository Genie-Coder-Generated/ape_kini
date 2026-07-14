import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/view_models/edit_shop_cubit/edit_shop_cubit.dart';
import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';
import 'package:shop/domain/entities/shop_entity.dart';
import 'package:shop/views/widgets/shop_edit_form.dart';

class ShopEditScreen extends StatelessWidget {
  const ShopEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopSelectionCubit, ShopSelectionState>(
      builder: (context, state) {
        final ShopEntity? shop = _getSelectedShop(state);

        return WidgetInitializer<ShopEntity?>(
          args: shop,
          onInit: (entity) => context.read<EditShopCubit>().initialize(entity),
          // Shop Edit Form to Add or Update Shop Info
          child: ShopEditForm(shop: shop),
        );
      },
    );
  }

  ShopEntity? _getSelectedShop(ShopSelectionState state) {
    return state is ShopSelected ? state.shopEntity : null;
  }
}
