import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:wishlist/views/widgets/create_wishlist_float_btn.dart';

import 'package:wishlist/views/widgets/wishlist_app_bar.dart';

import 'package:wishlist/views/widgets/wishlist_list_loader.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const WishlistAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const WishlistListLoader(),
      ),
      floatingActionButton: const CreateWishlistFloatBtn(),
    );
  }
}
