import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';
import 'package:shop_profile/view_models/shop_profile_list_cubit/shop_profile_list_cubit.dart';
import 'package:shop_profile/views/widgets/shop_profile_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class ShopProfileDetailsListLoader extends StatelessWidget {
  const ShopProfileDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopProfileListCubit, ShopProfileListState>(
        bloc: context.read<ShopProfileListCubit>()..loadAllShopProfiles(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is ShopProfileListLoaded) {
            final List<ShopProfileEntity> shopProfiles = state.shopProfileList;
            debugPrint(
                'ShopProfileList | shopProfiles length: ${shopProfiles.length}');

            return ShopProfileDetailsListBuilder(shopProfiles: shopProfiles);
          } else if (state is ShopProfileListLoading) {
            return const BuildLoading();
          } else if (state is ShopProfileListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(
                title: 'No ShopProfile Available.');
          }
        });
  }
}
