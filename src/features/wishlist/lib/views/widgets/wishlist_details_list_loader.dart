import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';
import 'package:wishlist/view_models/wishlist_list_cubit/wishlist_list_cubit.dart';
import 'package:wishlist/views/widgets/wishlist_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class WishlistDetailsListLoader extends StatelessWidget {
  const WishlistDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WishlistListCubit, WishlistListState>(
        bloc: context.read<WishlistListCubit>()..loadAllWishlists(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is WishlistListLoaded) {
            final List<WishlistEntity> wishlists = state.wishlistList;
            debugPrint('WishlistList | wishlists length: ${wishlists.length}');

            return WishlistDetailsListBuilder(wishlists: wishlists);
          } else if (state is WishlistListLoading) {
            return const BuildLoading();
          } else if (state is WishlistListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Wishlist Available.');
          }
        });
  }
}
