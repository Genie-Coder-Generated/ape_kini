import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_profile/assets/mock_data/fake_shop_profile_data.dart';
import 'package:shop_profile/view_models/save_shop_profile_list_cubit/save_shop_profile_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class ShopProfileListSaveRequestForm extends StatelessWidget {
  const ShopProfileListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveShopProfileListCubit>()
            .saveShopProfiles(shopProfiles: fakeShopProfiles),
      ),
    );
  }
}
