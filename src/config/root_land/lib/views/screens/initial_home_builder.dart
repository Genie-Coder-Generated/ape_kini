import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:builder_state/builder_state.dart';

import 'package:shop_home/views/screens/shop_home_bottom_nav_bar_screen.dart';

import 'package:shop/domain/entities/shop_entity.dart';
import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';
import 'package:shop/views/screens/shop_screen.dart';

class InitialHomeBuilder extends StatelessWidget {
  const InitialHomeBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ShopSelectionCubit>();

    return SelectionBuilder<ShopEntity, ShopSelectionState>(
      cubit: cubit,
      getSelected: (state) => state is ShopSelected ? state.shopEntity : null,
      unselectedBuilder: () => const ShopScreen(),
      selectedBuilder: (shop) => const ShopHomeBottomNavBarScreen(),
    );
  }
}
