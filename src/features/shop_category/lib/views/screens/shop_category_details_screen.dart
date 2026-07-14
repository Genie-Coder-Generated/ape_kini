import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:shop_category/views/widgets/create_shop_category_float_btn.dart';

import 'package:shop_category/views/widgets/shop_category_details_app_bar.dart';

import 'package:shop_category/views/widgets/build_shop_category_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_category/view_models/shop_category_selection_cubit/shop_category_selection_cubit.dart';

class ShopCategoryDetailsScreen extends StatelessWidget {
  const ShopCategoryDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<ShopCategorySelectionCubit>().unSelectShopCategory(),
      child: Scaffold(
        appBar: const ShopCategoryDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildShopCategoryDetails(),
        ),
        floatingActionButton: const CreateShopCategoryFloatBtn(),
      ),
    );
  }
}
