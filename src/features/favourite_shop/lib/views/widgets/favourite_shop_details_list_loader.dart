import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:favourite_shop/view_models/favourite_shop_list_cubit/favourite_shop_list_cubit.dart';
import 'package:favourite_shop/views/widgets/favourite_shop_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class FavouriteShopDetailsListLoader extends StatelessWidget {
  const FavouriteShopDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavouriteShopListCubit, FavouriteShopListState>(
        bloc: context.read<FavouriteShopListCubit>()..loadAllFavouriteShops(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is FavouriteShopListLoaded) {
            final List<FavouriteShopEntity> favouriteShops =
                state.favouriteShopList;
            debugPrint(
                'FavouriteShopList | favouriteShops length: ${favouriteShops.length}');

            return FavouriteShopDetailsListBuilder(
                favouriteShops: favouriteShops);
          } else if (state is FavouriteShopListLoading) {
            return const BuildLoading();
          } else if (state is FavouriteShopListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(
                title: 'No FavouriteShop Available.');
          }
        });
  }
}
