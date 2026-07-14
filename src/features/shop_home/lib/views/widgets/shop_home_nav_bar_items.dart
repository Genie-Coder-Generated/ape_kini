import 'package:flutter/material.dart';
import 'package:bottom_navigation/bottom_navigation.dart';
import 'package:shop_home/constants/shop_home_bottom_nav_bar_txt_const.dart';

import 'package:order/views/widgets/order_list_loader.dart';
import 'package:order/views/widgets/order_app_bar.dart';
import 'package:customer/views/widgets/customer_list_loader.dart';
import 'package:customer/views/widgets/customer_app_bar.dart';
import 'package:customer/views/widgets/create_customer_float_btn.dart';
import 'package:shop/views/widgets/supplier_list_loader.dart';
import 'package:chat/views/widgets/chat_list_loader.dart';
import 'package:chat/views/widgets/chat_app_bar.dart';
import 'package:my_shop/views/screens/my_shop_screen.dart';

/// BottomNavbar Screens
List<NavBarScreenModel> shopHomePages = [
  NavBarScreenModel(
    builder: (context) => OrderListLoader(),
    appBar: OrderAppBar(),
  ),
  NavBarScreenModel(
    builder: (context) => CustomerListLoader(),
    appBar: CustomerAppBar(),
    fab: CreateCustomerFloatBtn(),
  ),
  NavBarScreenModel(
    builder: (context) => SupplierListLoader(),
  ),
  NavBarScreenModel(
    builder: (context) => ChatListLoader(),
    appBar: ChatAppBar(),
  ),
  NavBarScreenModel(
    builder: (context) => MyShopScreen(),
  ),
];

/// BottomNavbar Tab Options
List<NavBarItem> shopHomeNavBarItems = [
  NavBarItem(
    icon: Icons.shopping_bag,
    label: ShopHomeBottomNavBarTxtConst.order,
    badge: BadgeModel(badgeKey: ShopHomeBottomNavBarTxtConst.order),
  ),
  NavBarItem(
    icon: Icons.group,
    label: ShopHomeBottomNavBarTxtConst.customer,
    badge: BadgeModel(badgeKey: ShopHomeBottomNavBarTxtConst.customer),
  ),
  NavBarItem(
    icon: Icons.store_mall_directory,
    label: ShopHomeBottomNavBarTxtConst.supplier,
    badge: BadgeModel(badgeKey: ShopHomeBottomNavBarTxtConst.supplier),
  ),
  NavBarItem(
    icon: Icons.chat,
    label: ShopHomeBottomNavBarTxtConst.chat,
    badge: BadgeModel(badgeKey: ShopHomeBottomNavBarTxtConst.chat),
  ),
  NavBarItem(
    icon: Icons.storefront_rounded,
    label: ShopHomeBottomNavBarTxtConst.myShop,
    badge: BadgeModel(badgeKey: ShopHomeBottomNavBarTxtConst.myShop),
  ),
];
