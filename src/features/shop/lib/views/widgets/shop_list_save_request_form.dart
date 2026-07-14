import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/assets/mock_data/fake_shop_data.dart';
import 'package:shop/view_models/save_shop_list_cubit/save_shop_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class ShopListSaveRequestForm extends StatelessWidget {
  const ShopListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () =>
            context.read<SaveShopListCubit>().saveShops(shops: fakeShops),
      ),
    );
  }
}
