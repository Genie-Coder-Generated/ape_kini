import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:shop_profile/views/widgets/create_shop_profile_float_btn.dart';

import 'package:shop_profile/views/widgets/shop_profile_details_app_bar.dart';

import 'package:shop_profile/views/widgets/build_shop_profile_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_profile/view_models/shop_profile_selection_cubit/shop_profile_selection_cubit.dart';

class ShopProfileDetailsScreen extends StatelessWidget {
  const ShopProfileDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<ShopProfileSelectionCubit>().unSelectShopProfile(),
      child: Scaffold(
        appBar: const ShopProfileDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildShopProfileDetails(),
        ),
        floatingActionButton: const CreateShopProfileFloatBtn(),
      ),
    );
  }
}
