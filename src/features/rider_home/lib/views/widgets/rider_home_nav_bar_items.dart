import 'package:flutter/material.dart';
import 'package:bottom_navigation/bottom_navigation.dart';
import 'package:rider_home/constants/rider_home_bottom_nav_bar_txt_const.dart';

import 'package:rider_home/views/screens/rider_home_screen.dart';
import 'package:delivery/views/widgets/delivery_list_loader.dart';
import 'package:delivery/views/widgets/delivery_app_bar.dart';
import 'package:earning/views/widgets/earning_list_loader.dart';
import 'package:earning/views/widgets/earning_app_bar.dart';
import 'package:chat/views/widgets/chat_list_loader.dart';
import 'package:chat/views/widgets/chat_app_bar.dart';
import 'package:chat/views/widgets/create_chat_float_btn.dart';

/// BottomNavbar Screens
List<NavBarScreenModel> riderHomePages = [
  NavBarScreenModel(
    builder: (context) => RiderHomeScreen(),
  ),
  NavBarScreenModel(
    builder: (context) => DeliveryListLoader(),
    appBar: DeliveryAppBar(),
  ),
  NavBarScreenModel(
    builder: (context) => EarningListLoader(),
    appBar: EarningAppBar(),
  ),
  NavBarScreenModel(
    builder: (context) => ChatListLoader(),
    appBar: ChatAppBar(),
    fab: CreateChatFloatBtn(),
  ),
];

/// BottomNavbar Tab Options
List<NavBarItem> riderHomeNavBarItems = [
  NavBarItem(
    icon: Icons.home,
    label: RiderHomeBottomNavBarTxtConst.riderHome,
    badge: BadgeModel(badgeKey: RiderHomeBottomNavBarTxtConst.riderHome),
  ),
  NavBarItem(
    icon: Icons.help,
    label: RiderHomeBottomNavBarTxtConst.delivery,
    badge: BadgeModel(badgeKey: RiderHomeBottomNavBarTxtConst.delivery),
  ),
  NavBarItem(
    icon: Icons.shopping_cart,
    label: RiderHomeBottomNavBarTxtConst.earning,
    badge: BadgeModel(badgeKey: RiderHomeBottomNavBarTxtConst.earning),
  ),
  NavBarItem(
    icon: Icons.chat,
    label: RiderHomeBottomNavBarTxtConst.chat,
    badge: BadgeModel(badgeKey: RiderHomeBottomNavBarTxtConst.chat),
  ),
];
