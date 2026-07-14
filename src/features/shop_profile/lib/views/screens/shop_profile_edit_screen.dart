import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_profile/view_models/edit_shop_profile_cubit/edit_shop_profile_cubit.dart';
import 'package:shop_profile/view_models/shop_profile_selection_cubit/shop_profile_selection_cubit.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';
import 'package:shop_profile/views/widgets/shop_profile_edit_form.dart';

class ShopProfileEditScreen extends StatelessWidget {
  const ShopProfileEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopProfileSelectionCubit, ShopProfileSelectionState>(
      builder: (context, state) {
        final ShopProfileEntity? shopProfile = _getSelectedShopProfile(state);

        return WidgetInitializer<ShopProfileEntity?>(
          args: shopProfile,
          onInit: (entity) =>
              context.read<EditShopProfileCubit>().initialize(entity),
          // ShopProfile Edit Form to Add or Update ShopProfile Info
          child: ShopProfileEditForm(shopProfile: shopProfile),
        );
      },
    );
  }

  ShopProfileEntity? _getSelectedShopProfile(ShopProfileSelectionState state) {
    return state is ShopProfileSelected ? state.shopProfileEntity : null;
  }
}
