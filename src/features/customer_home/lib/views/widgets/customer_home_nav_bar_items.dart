import 'package:flutter/material.dart';
import 'package:bottom_navigation/bottom_navigation.dart';
import 'package:customer_home/constants/customer_home_bottom_nav_bar_txt_const.dart';

import 'package:customer_home/views/screens/customer_home_screen.dart';
import 'package:favourite_shop/views/widgets/favourite_shop_list_loader.dart';
import 'package:favourite_shop/views/widgets/favourite_shop_app_bar.dart';
import 'package:favourite_shop/views/widgets/create_favourite_shop_float_btn.dart';
import 'package:cart/views/widgets/cart_list_loader.dart';
import 'package:cart/views/widgets/cart_app_bar.dart';
import 'package:order/views/widgets/order_list_loader.dart';
import 'package:order/views/widgets/order_app_bar.dart';
import 'package:chat/views/widgets/chat_list_loader.dart';
import 'package:chat/views/widgets/chat_app_bar.dart';

/// BottomNavbar Screens
List<NavBarScreenModel> customerHomePages = [
  NavBarScreenModel(
    builder: (context) => CustomerHomeScreen(),
  ),
  NavBarScreenModel(
    builder: (context) => FavouriteShopListLoader(),
    appBar: FavouriteShopAppBar(),
    fab: CreateFavouriteShopFloatBtn(),
  ),
  NavBarScreenModel(
    builder: (context) => CartListLoader(),
    appBar: CartAppBar(),
  ),
  NavBarScreenModel(
    builder: (context) => OrderListLoader(),
    appBar: OrderAppBar(),
  ),
  NavBarScreenModel(
    builder: (context) => ChatListLoader(),
    appBar: ChatAppBar(),
  ),
];

/// BottomNavbar Tab Options
List<NavBarItem> customerHomeNavBarItems = [
  NavBarItem(
    icon: Icons.home,
    label: CustomerHomeBottomNavBarTxtConst.customerHome,
    badge: BadgeModel(badgeKey: CustomerHomeBottomNavBarTxtConst.customerHome),
  ),
  NavBarItem(
    icon: Icons.favorite,
    label: CustomerHomeBottomNavBarTxtConst.favouriteShop,
    badge: BadgeModel(badgeKey: CustomerHomeBottomNavBarTxtConst.favouriteShop),
  ),
  NavBarItem(
    icon: Icons.shopping_cart,
    label: CustomerHomeBottomNavBarTxtConst.cart,
    badge: BadgeModel(badgeKey: CustomerHomeBottomNavBarTxtConst.cart),
  ),
  NavBarItem(
    icon: Icons.help,
    label: CustomerHomeBottomNavBarTxtConst.order,
    badge: BadgeModel(badgeKey: CustomerHomeBottomNavBarTxtConst.order),
  ),
  NavBarItem(
    icon: Icons.chat,
    label: CustomerHomeBottomNavBarTxtConst.chat,
    badge: BadgeModel(badgeKey: CustomerHomeBottomNavBarTxtConst.chat),
  ),
];
