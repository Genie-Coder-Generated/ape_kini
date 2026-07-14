import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:shop/domain/entities/shop_entity.dart';
import 'package:shop/view_models/shop_list_cubit/shop_list_cubit.dart';
import 'package:shop/views/widgets/shop_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class ShopDetailsListLoader extends StatelessWidget {
  const ShopDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => context.read<ShopListCubit>().loadAllShops(),
      child: BlocBuilder<ShopListCubit, ShopListState>(
          bloc: context.read<ShopListCubit>()..loadAllShops(),
          buildWhen: (previous, current) => previous != current,
          builder: (context, state) {
            if (state is ShopListLoaded) {
              final List<ShopEntity> shops = state.shopList;
              debugPrint('ShopList | shops length: ${shops.length}');

              return ShopDetailsListBuilder(shops: shops);
            } else if (state is ShopListLoading) {
              return const BuildLoading();
            } else if (state is ShopListLoadingFailed) {
              return ErrorMsgBuilder(title: state.message);
            } else {
              return const StateMessageBuilder(title: 'No Shop Available.');
            }
          }),
    );
  }
}
