import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_category/assets/mock_data/fake_shop_category_data.dart';
import 'package:shop_category/view_models/save_shop_category_list_cubit/save_shop_category_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class ShopCategoryListSaveRequestForm extends StatelessWidget {
  const ShopCategoryListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveShopCategoryListCubit>()
            .saveShopCategories(shopCategories: fakeShopCategories),
      ),
    );
  }
}
