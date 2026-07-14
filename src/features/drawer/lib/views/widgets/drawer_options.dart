import 'package:drawer/constants/drawer_txt_const.dart';
import 'package:drawer/views/widgets/drawer_item.dart';
import 'package:flutter/material.dart';
import 'package:drawer/constants/drawer_router_path_const.dart';
import 'package:theme/theme.dart';
import 'package:app_style/app_text_styles.dart';

class AppDrawerOptions extends StatelessWidget {
  const AppDrawerOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView(
        children: <Widget>[
          // Drawer options

          const Text(
            'My Account',
            style: AppTextStyles.titleSmall,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.switchRole,
            icon: Icons.swap_horiz_rounded,
            route: DrawerRouterPathConst.switchRoleRoute,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.myProfile,
            icon: Icons.person_rounded,
            route: DrawerRouterPathConst.myProfileRoute,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.myShop,
            icon: Icons.store_rounded,
            route: DrawerRouterPathConst.myShopRoute,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.myOrders,
            icon: Icons.shopping_bag_rounded,
            route: DrawerRouterPathConst.myOrdersRoute,
          ),

          const Divider(),

          const Text(
            'Business Tools',
            style: AppTextStyles.titleSmall,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.inventoryManagement,
            icon: Icons.inventory_rounded,
            route: DrawerRouterPathConst.inventoryManagementRoute,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.duesPayments,
            icon: Icons.payment_rounded,
            route: DrawerRouterPathConst.duesPaymentsRoute,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.reportsAnalytics,
            icon: Icons.analytics_rounded,
            route: DrawerRouterPathConst.reportsAnalyticsRoute,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.suppliers,
            icon: Icons.local_shipping_rounded,
            route: DrawerRouterPathConst.suppliersRoute,
          ),

          const Divider(),

          const Text(
            'Settings',
            style: AppTextStyles.titleSmall,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.changePassword,
            icon: Icons.lock_rounded,
            route: DrawerRouterPathConst.changePasswordRoute,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.changePhoneNumber,
            icon: Icons.phone_rounded,
            route: DrawerRouterPathConst.changePhoneNumberRoute,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.language,
            icon: Icons.language_rounded,
            route: DrawerRouterPathConst.languageRoute,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.notifications,
            icon: Icons.notifications_rounded,
            route: DrawerRouterPathConst.notificationsRoute,
          ),

          const Divider(),

          const Text(
            'Support Info',
            style: AppTextStyles.titleSmall,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.helpTutorial,
            icon: Icons.help,
            route: DrawerRouterPathConst.helpTutorialRoute,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.contactUs,
            icon: Icons.contact_support_rounded,
            route: DrawerRouterPathConst.contactUsRoute,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.aboutUs,
            icon: Icons.info_rounded,
            route: DrawerRouterPathConst.aboutUsRoute,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.rateUs,
            icon: Icons.star_rounded,
            route: DrawerRouterPathConst.rateUsRoute,
          ),
        ],
      ),
    );
  }
}
