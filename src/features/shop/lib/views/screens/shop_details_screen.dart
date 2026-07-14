import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:shop/views/widgets/create_shop_float_btn.dart';

import 'package:shop/views/widgets/shop_details_app_bar.dart';

import 'package:shop/views/widgets/build_shop_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

class ShopDetailsScreen extends StatelessWidget {
  const ShopDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<ShopSelectionCubit>().unSelectShop(),
      child: Scaffold(
        appBar: const ShopDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildShopDetails(),
        ),
        floatingActionButton: const CreateShopFloatBtn(),
      ),
    );
  }
}
