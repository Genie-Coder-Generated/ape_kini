import 'package:flutter/material.dart';
import 'package:bottom_navigation/bottom_navigation.dart';
import 'package:admin_home/constants/admin_home_bottom_nav_bar_txt_const.dart';

import 'package:admin_dashboard/views/screens/dashboard_screen.dart';
import 'package:shop/views/widgets/shop_list_loader.dart';
import 'package:shop/views/widgets/shop_app_bar.dart';
import 'package:subscription/views/widgets/subscription_list_loader.dart';
import 'package:subscription/views/widgets/subscription_app_bar.dart';
import 'package:revenue/views/widgets/revenue_list_loader.dart';
import 'package:revenue/views/widgets/revenue_app_bar.dart';
import 'package:admin_dashboard/views/screens/more_screen.dart';

/// BottomNavbar Screens
List<NavBarScreenModel> adminHomePages = [
  NavBarScreenModel(
    builder: (context) => DashboardScreen(),
  ),
  NavBarScreenModel(
    builder: (context) => ShopListLoader(),
    appBar: ShopAppBar(),
  ),
  NavBarScreenModel(
    builder: (context) => SubscriptionListLoader(),
    appBar: SubscriptionAppBar(),
  ),
  NavBarScreenModel(
    builder: (context) => RevenueListLoader(),
    appBar: RevenueAppBar(),
  ),
  NavBarScreenModel(
    builder: (context) => MoreScreen(),
  ),
];

/// BottomNavbar Tab Options
List<NavBarItem> adminHomeNavBarItems = [
  NavBarItem(
    icon: Icons.dashboard_outlined,
    label: AdminHomeBottomNavBarTxtConst.dashboard,
    badge: BadgeModel(badgeKey: AdminHomeBottomNavBarTxtConst.dashboard),
  ),
  NavBarItem(
    icon: Icons.store_outlined,
    label: AdminHomeBottomNavBarTxtConst.shop,
    badge: BadgeModel(badgeKey: AdminHomeBottomNavBarTxtConst.shop),
  ),
  NavBarItem(
    icon: Icons.card_membership_outlined,
    label: AdminHomeBottomNavBarTxtConst.subscription,
    badge: BadgeModel(badgeKey: AdminHomeBottomNavBarTxtConst.subscription),
  ),
  NavBarItem(
    icon: Icons.attach_money,
    label: AdminHomeBottomNavBarTxtConst.revenue,
    badge: BadgeModel(badgeKey: AdminHomeBottomNavBarTxtConst.revenue),
  ),
  NavBarItem(
    icon: Icons.menu,
    label: AdminHomeBottomNavBarTxtConst.more,
    badge: BadgeModel(badgeKey: AdminHomeBottomNavBarTxtConst.more),
  ),
];
