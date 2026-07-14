import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wishlist/view_models/edit_wishlist_cubit/edit_wishlist_cubit.dart';
import 'package:wishlist/view_models/wishlist_selection_cubit/wishlist_selection_cubit.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';
import 'package:wishlist/views/widgets/wishlist_edit_form.dart';

class WishlistEditScreen extends StatelessWidget {
  const WishlistEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WishlistSelectionCubit, WishlistSelectionState>(
      builder: (context, state) {
        final WishlistEntity? wishlist = _getSelectedWishlist(state);

        return WidgetInitializer<WishlistEntity?>(
          args: wishlist,
          onInit: (entity) =>
              context.read<EditWishlistCubit>().initialize(entity),
          // Wishlist Edit Form to Add or Update Wishlist Info
          child: WishlistEditForm(wishlist: wishlist),
        );
      },
    );
  }

  WishlistEntity? _getSelectedWishlist(WishlistSelectionState state) {
    return state is WishlistSelected ? state.wishlistEntity : null;
  }
}
