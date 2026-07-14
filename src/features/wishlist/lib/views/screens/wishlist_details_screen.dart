import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:wishlist/views/widgets/create_wishlist_float_btn.dart';

import 'package:wishlist/views/widgets/wishlist_details_app_bar.dart';

import 'package:wishlist/views/widgets/build_wishlist_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wishlist/view_models/wishlist_selection_cubit/wishlist_selection_cubit.dart';

class WishlistDetailsScreen extends StatelessWidget {
  const WishlistDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<WishlistSelectionCubit>().unSelectWishlist(),
      child: Scaffold(
        appBar: const WishlistDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildWishlistDetails(),
        ),
        floatingActionButton: const CreateWishlistFloatBtn(),
      ),
    );
  }
}
