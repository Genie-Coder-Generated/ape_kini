import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:register/dependency_injection/get_it_di_register.dart';
import 'register_common_bloc_provider.dart';
import 'package:reusable_editor/config/bloc_provider/register_reusable_editor_bloc_provider.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:language_translator/language_translator.dart';

import 'package:auth/config/bloc_provider/register_auth_bloc_provider.dart';

import 'package:intro/config/bloc_provider/register_intro_bloc_provider.dart';

import 'package:theme_setting/theme_setting.dart';

import 'package:location_reader/location_reader.dart';

import 'package:bottom_navigation/bottom_navigation.dart';

import 'package:drawer/config/bloc_provider/register_drawer_bloc_provider.dart';

/// ----- Todo! add Features Import ------
import 'package:activity_log/config/bloc_provider/register_activity_log_bloc_provider.dart';
import 'package:admin/config/bloc_provider/register_admin_bloc_provider.dart';
import 'package:chat/config/bloc_provider/register_chat_bloc_provider.dart';
import 'package:message/config/bloc_provider/register_message_bloc_provider.dart';
import 'package:commission_rule/config/bloc_provider/register_commission_rule_bloc_provider.dart';
import 'package:issue/config/bloc_provider/register_issue_bloc_provider.dart';
import 'package:measurement/config/bloc_provider/register_measurement_bloc_provider.dart';
import 'package:unit/config/bloc_provider/register_unit_bloc_provider.dart';
import 'package:payment/config/bloc_provider/register_payment_bloc_provider.dart';
import 'package:payment_transaction/config/bloc_provider/register_payment_transaction_bloc_provider.dart';
import 'package:rider/config/bloc_provider/register_rider_bloc_provider.dart';
import 'package:delivery_history/config/bloc_provider/register_delivery_history_bloc_provider.dart';
import 'package:document/config/bloc_provider/register_document_bloc_provider.dart';
import 'package:earning/config/bloc_provider/register_earning_bloc_provider.dart';
import 'package:shift/config/bloc_provider/register_shift_bloc_provider.dart';
import 'package:shop/config/bloc_provider/register_shop_bloc_provider.dart';
import 'package:branch/config/bloc_provider/register_branch_bloc_provider.dart';
import 'package:batch_loss/config/bloc_provider/register_batch_loss_bloc_provider.dart';
import 'package:cash/config/bloc_provider/register_cash_bloc_provider.dart';
import 'package:delivery/config/bloc_provider/register_delivery_bloc_provider.dart';
import 'package:delivery_item/config/bloc_provider/register_delivery_item_bloc_provider.dart';
import 'package:expense/config/bloc_provider/register_expense_bloc_provider.dart';
import 'package:inventory/config/bloc_provider/register_inventory_bloc_provider.dart';
import 'package:order/config/bloc_provider/register_order_bloc_provider.dart';
import 'package:order_item/config/bloc_provider/register_order_item_bloc_provider.dart';
import 'package:refund_transaction/config/bloc_provider/register_refund_transaction_bloc_provider.dart';
import 'package:revenue/config/bloc_provider/register_revenue_bloc_provider.dart';
import 'package:sell_transaction/config/bloc_provider/register_sell_transaction_bloc_provider.dart';
import 'package:customer/config/bloc_provider/register_customer_bloc_provider.dart';
import 'package:due/config/bloc_provider/register_due_bloc_provider.dart';
import 'package:re_payment/config/bloc_provider/register_re_payment_bloc_provider.dart';
import 'package:inventory_adjustment/config/bloc_provider/register_inventory_adjustment_bloc_provider.dart';
import 'package:payment_ref/config/bloc_provider/register_payment_ref_bloc_provider.dart';
import 'package:product/config/bloc_provider/register_product_bloc_provider.dart';
import 'package:batch/config/bloc_provider/register_batch_bloc_provider.dart';
import 'package:product_revenue/config/bloc_provider/register_product_revenue_bloc_provider.dart';
import 'package:review/config/bloc_provider/register_review_bloc_provider.dart';
import 'package:selling_unit_revenue/config/bloc_provider/register_selling_unit_revenue_bloc_provider.dart';
import 'package:staff/config/bloc_provider/register_staff_bloc_provider.dart';
import 'package:salary/config/bloc_provider/register_salary_bloc_provider.dart';
import 'package:attendance/config/bloc_provider/register_attendance_bloc_provider.dart';
import 'package:subscription/config/bloc_provider/register_subscription_bloc_provider.dart';
import 'package:shop_category/config/bloc_provider/register_shop_category_bloc_provider.dart';
import 'package:product_category/config/bloc_provider/register_product_category_bloc_provider.dart';
import 'package:product_sub_category/config/bloc_provider/register_product_sub_category_bloc_provider.dart';
import 'package:shop_profile/config/bloc_provider/register_shop_profile_bloc_provider.dart';
import 'package:subscription_plan/config/bloc_provider/register_subscription_plan_bloc_provider.dart';
import 'package:system_announcement/config/bloc_provider/register_system_announcement_bloc_provider.dart';
import 'package:user/config/bloc_provider/register_user_bloc_provider.dart';
import 'package:cart/config/bloc_provider/register_cart_bloc_provider.dart';
import 'package:cart_item/config/bloc_provider/register_cart_item_bloc_provider.dart';
import 'package:delivery_address/config/bloc_provider/register_delivery_address_bloc_provider.dart';
import 'package:favourite_shop/config/bloc_provider/register_favourite_shop_bloc_provider.dart';
import 'package:notification/config/bloc_provider/register_notification_bloc_provider.dart';
import 'package:referral/config/bloc_provider/register_referral_bloc_provider.dart';
import 'package:support_ticket/config/bloc_provider/register_support_ticket_bloc_provider.dart';
import 'package:wishlist/config/bloc_provider/register_wishlist_bloc_provider.dart';
import 'package:withdrawal_request/config/bloc_provider/register_withdrawal_request_bloc_provider.dart';

class BlocProviderRegister extends StatefulWidget {
  const BlocProviderRegister({super.key, required this.child});

  final Widget child;

  @override
  State<BlocProviderRegister> createState() => _BlocProviderRegisterState();
}

class _BlocProviderRegisterState extends State<BlocProviderRegister> {
  // add all Bloc & Cubit init

  /// ---- Declare Variables -----

  // late Bloc _bloc;

  @override
  void initState() {
    super.initState();

    // --- Init -----

    // ---- Fields -----
    initReusableEditorBlocProvider();
    initLanguageSettingBlocProvider();

    // ---- Theme -----
    initThemeSettingBlocProvider();

    // ---- intro -----
    initIntroBlocProvider();

    //

    //  ----- Drawer ------
    initDrawerBlocProvider();

    /// ----- Common Features ------

    initAuthBlocProvider();

    initLocationBlocProvider();

    initBottomNavigationBlocProvider();

    initCommonBlocProvider();

    /// ----- Todo! add Features Init ------
  }

  @override
  void dispose() {
    super.dispose();

    //  ---- Dispose -----

    //  _bloc.close();

    /// ---- Fields -----
    disposeReusableEditorBlocProvider();
    disposeLanguageSettingBlocProvider();

    // ---- theme -----
    disposeThemeSettingBlocProvider();

    // ---- intro -----
    disposeIntroBlocProvider();

    // ---- Drawer -----
    disposeDrawerBlocProvider();

    /// ----- Common Features ------

    disposeAuthBlocProvider();

    disposeLocationBlocProvider();

    disposeBottomNavigationBlocProvider();

    disposeCommonBlocProvider();

    /// ----- Todo! add Features dispose ------
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // ---- Fields ----
        ...reusableEditorBlocProviders,
        ...languageSettingBlocProviders,

        // ---- Theme -------
        ...themeSettingBlocProviders,

        // ----- Intro -----
        ...introBlocProviders,

        /// ----- Common Features ------

        ...locationBlocProviders,

        ...UserBlocProvider.providers,

        ...authBlocProviders,

        ...bottomNavigationBlocProviders,

        ...commonBlocProviders,

        // ---- Drawer ----
        ...drawerBlocProviders,

        /// ----- Todo! add Features Bloc ------
        ...ActivityLogBlocProvider.providers,
        ...AdminBlocProvider.providers,
        ...ChatBlocProvider.providers,
        ...MessageBlocProvider.providers,
        ...CommissionRuleBlocProvider.providers,
        ...IssueBlocProvider.providers,
        ...MeasurementBlocProvider.providers,
        ...UnitBlocProvider.providers,
        ...PaymentBlocProvider.providers,
        ...PaymentTransactionBlocProvider.providers,
        ...RiderBlocProvider.providers,
        ...DeliveryHistoryBlocProvider.providers,
        ...DocumentBlocProvider.providers,
        ...EarningBlocProvider.providers,
        ...ShiftBlocProvider.providers,
        ...ShopBlocProvider.providers,
        ...BranchBlocProvider.providers,
        ...BatchLossBlocProvider.providers,
        ...CashBlocProvider.providers,
        ...DeliveryBlocProvider.providers,
        ...DeliveryItemBlocProvider.providers,
        ...ExpenseBlocProvider.providers,
        ...InventoryBlocProvider.providers,
        ...OrderBlocProvider.providers,
        ...OrderItemBlocProvider.providers,
        ...RefundTransactionBlocProvider.providers,
        ...RevenueBlocProvider.providers,
        ...SellTransactionBlocProvider.providers,
        ...CustomerBlocProvider.providers,
        ...DueBlocProvider.providers,
        ...RePaymentBlocProvider.providers,
        ...InventoryAdjustmentBlocProvider.providers,
        ...PaymentRefBlocProvider.providers,
        ...ProductBlocProvider.providers,
        ...BatchBlocProvider.providers,
        ...ProductRevenueBlocProvider.providers,
        ...ReviewBlocProvider.providers,
        ...SellingUnitRevenueBlocProvider.providers,
        ...StaffBlocProvider.providers,
        ...SalaryBlocProvider.providers,
        ...AttendanceBlocProvider.providers,
        ...SubscriptionBlocProvider.providers,
        ...ShopCategoryBlocProvider.providers,
        ...ProductCategoryBlocProvider.providers,
        ...ProductSubCategoryBlocProvider.providers,
        ...ShopProfileBlocProvider.providers,
        ...SubscriptionPlanBlocProvider.providers,
        ...SystemAnnouncementBlocProvider.providers,
        ...CartBlocProvider.providers,
        ...CartItemBlocProvider.providers,
        ...DeliveryAddressBlocProvider.providers,
        ...FavouriteShopBlocProvider.providers,
        ...NotificationBlocProvider.providers,
        ...ReferralBlocProvider.providers,
        ...SupportTicketBlocProvider.providers,
        ...WishlistBlocProvider.providers,
        ...WithdrawalRequestBlocProvider.providers,
      ],
      child: widget.child,
    );
  }
}
