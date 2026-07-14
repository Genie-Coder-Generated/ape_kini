import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:favourite_shop/views/widgets/create_favourite_shop_float_btn.dart';

import 'package:favourite_shop/views/widgets/favourite_shop_details_app_bar.dart';

import 'package:favourite_shop/views/widgets/build_favourite_shop_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:favourite_shop/view_models/favourite_shop_selection_cubit/favourite_shop_selection_cubit.dart';

class FavouriteShopDetailsScreen extends StatelessWidget {
  const FavouriteShopDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<FavouriteShopSelectionCubit>().unSelectFavouriteShop(),
      child: Scaffold(
        appBar: const FavouriteShopDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildFavouriteShopDetails(),
        ),
        floatingActionButton: const CreateFavouriteShopFloatBtn(),
      ),
    );
  }
}
