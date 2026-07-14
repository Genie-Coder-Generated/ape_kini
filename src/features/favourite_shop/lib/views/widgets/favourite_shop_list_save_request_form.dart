import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:favourite_shop/assets/mock_data/fake_favourite_shop_data.dart';
import 'package:favourite_shop/view_models/save_favourite_shop_list_cubit/save_favourite_shop_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class FavouriteShopListSaveRequestForm extends StatelessWidget {
  const FavouriteShopListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveFavouriteShopListCubit>()
            .saveFavouriteShops(favouriteShops: fakeFavouriteShops),
      ),
    );
  }
}
