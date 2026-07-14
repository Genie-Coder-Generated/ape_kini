import 'package:wishlist/view_models/wishlist_list_cubit/wishlist_list_cubit.dart';
import 'package:wishlist/view_models/wishlist_selection_cubit/wishlist_selection_cubit.dart';
import 'package:wishlist/view_models/edit_wishlist_cubit/edit_wishlist_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wishlist/wishlist.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:wishlist/view_models/save_wishlist_list_cubit/save_wishlist_list_cubit.dart';



abstract final class WishlistBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Wishlist Bloc Provider ------
    BlocProvider<WishlistSelectionCubit>.value(
      value: sl<WishlistSelectionCubit>(),
    ),
    BlocProvider<EditWishlistCubit>(
      create: (BuildContext context) => sl<EditWishlistCubit>(),
    ),
    BlocProvider<WishlistListCubit>(
      create: (BuildContext context) => sl<WishlistListCubit>(),
    ),
    BlocProvider<SaveWishlistListCubit>(
      create: (BuildContext context) => sl<SaveWishlistListCubit>(),
    ),
    
  ];
}