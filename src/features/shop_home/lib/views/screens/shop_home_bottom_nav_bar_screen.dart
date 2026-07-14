import 'package:bottom_navigation/views/screens/bottom_nav_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:shop_home/views/widgets/shop_home_nav_bar_items.dart';
import 'package:drawer/drawer.dart';

class ShopHomeBottomNavBarScreen extends StatelessWidget {
  const ShopHomeBottomNavBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavScaffold(
      drawer: const AppDrawer(),
      navBarItems: shopHomeNavBarItems,
      pages: shopHomePages,
      // initScreenIndex: 0,
    );
  }
}
