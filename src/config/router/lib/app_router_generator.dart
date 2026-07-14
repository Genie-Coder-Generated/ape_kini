import 'package:auth/auth.dart';
import 'package:flutter/material.dart';
import 'package:root_land/root_land.dart';
import 'constants/router_path_const.dart';
import 'package:intro/constants/intro_router_path_const.dart';
import 'package:intro/views/screens/intro_screen.dart';
import 'package:user/constants/user_router_path_const.dart';
import 'package:user/views/screens/user_screen.dart';
import 'package:about_us/constants/about_us_router_path_const.dart';
import 'package:about_us/screens/about_us_screen.dart';
import 'package:contact_us/constants/contact_us_router_path_const.dart';
import 'package:contact_us/screens/contact_us_screen.dart';
import 'package:drawer/constants/drawer_router_path_const.dart';
import 'package:drawer/views/screens/user_profile_setting_screen.dart';

import 'package:auth/views/phone_verification/screens/otp_input_screen.dart';

/// ----- Todo! add Features Import ------
import 'package:rider_home/views/screens/rider_home_bottom_nav_bar_screen.dart';
import 'package:rider_home/constants/rider_home_router_path_const.dart';
import 'package:admin_home/views/screens/admin_home_bottom_nav_bar_screen.dart';
import 'package:admin_home/constants/admin_home_router_path_const.dart';
import 'package:shop_home/views/screens/shop_home_bottom_nav_bar_screen.dart';
import 'package:shop_home/constants/shop_home_router_path_const.dart';
import 'package:customer_home/views/screens/customer_home_bottom_nav_bar_screen.dart';
import 'package:customer_home/constants/customer_home_router_path_const.dart';
import 'package:activity_log/constants/activity_log_router_path_const.dart';

import 'package:activity_log/views/screens/activity_log_screen.dart';
import 'package:activity_log/views/screens/activity_log_details_screen.dart';
import 'package:admin/constants/admin_router_path_const.dart';

import 'package:admin/views/screens/admin_screen.dart';
import 'package:admin/views/screens/admin_details_screen.dart';
import 'package:chat/constants/chat_router_path_const.dart';

import 'package:chat/views/screens/chat_screen.dart';
import 'package:chat/views/screens/chat_details_screen.dart';
import 'package:message/constants/message_router_path_const.dart';

import 'package:message/views/screens/message_screen.dart';
import 'package:message/views/screens/message_details_screen.dart';
import 'package:commission_rule/constants/commission_rule_router_path_const.dart';

import 'package:commission_rule/views/screens/commission_rule_screen.dart';
import 'package:commission_rule/views/screens/commission_rule_details_screen.dart';
import 'package:issue/constants/issue_router_path_const.dart';

import 'package:issue/views/screens/issue_screen.dart';
import 'package:issue/views/screens/issue_details_screen.dart';
import 'package:measurement/constants/measurement_router_path_const.dart';

import 'package:measurement/views/screens/measurement_screen.dart';
import 'package:measurement/views/screens/measurement_details_screen.dart';
import 'package:unit/constants/unit_router_path_const.dart';

import 'package:unit/views/screens/unit_screen.dart';
import 'package:unit/views/screens/unit_details_screen.dart';
import 'package:payment/constants/payment_router_path_const.dart';

import 'package:payment/views/screens/payment_screen.dart';
import 'package:payment/views/screens/payment_details_screen.dart';
import 'package:payment_transaction/constants/payment_transaction_router_path_const.dart';

import 'package:payment_transaction/views/screens/payment_transaction_screen.dart';
import 'package:payment_transaction/views/screens/payment_transaction_details_screen.dart';
import 'package:rider/constants/rider_router_path_const.dart';

import 'package:rider/views/screens/rider_screen.dart';
import 'package:rider/views/screens/rider_details_screen.dart';
import 'package:delivery_history/constants/delivery_history_router_path_const.dart';

import 'package:delivery_history/views/screens/delivery_history_screen.dart';
import 'package:delivery_history/views/screens/delivery_history_details_screen.dart';
import 'package:document/constants/document_router_path_const.dart';

import 'package:document/views/screens/document_screen.dart';
import 'package:document/views/screens/document_details_screen.dart';
import 'package:earning/constants/earning_router_path_const.dart';

import 'package:earning/views/screens/earning_screen.dart';
import 'package:earning/views/screens/earning_details_screen.dart';
import 'package:shift/constants/shift_router_path_const.dart';

import 'package:shift/views/screens/shift_screen.dart';
import 'package:shift/views/screens/shift_details_screen.dart';
import 'package:shop/constants/shop_router_path_const.dart';

import 'package:shop/views/screens/shop_screen.dart';
import 'package:shop/views/screens/shop_details_screen.dart';
import 'package:branch/constants/branch_router_path_const.dart';

import 'package:branch/views/screens/branch_screen.dart';
import 'package:branch/views/screens/branch_details_screen.dart';
import 'package:batch_loss/constants/batch_loss_router_path_const.dart';

import 'package:batch_loss/views/screens/batch_loss_screen.dart';
import 'package:batch_loss/views/screens/batch_loss_details_screen.dart';
import 'package:cash/constants/cash_router_path_const.dart';

import 'package:cash/views/screens/cash_screen.dart';
import 'package:cash/views/screens/cash_details_screen.dart';
import 'package:delivery/constants/delivery_router_path_const.dart';

import 'package:delivery/views/screens/delivery_screen.dart';
import 'package:delivery/views/screens/delivery_details_screen.dart';
import 'package:delivery_item/constants/delivery_item_router_path_const.dart';

import 'package:delivery_item/views/screens/delivery_item_screen.dart';
import 'package:delivery_item/views/screens/delivery_item_details_screen.dart';
import 'package:expense/constants/expense_router_path_const.dart';

import 'package:expense/views/screens/expense_screen.dart';
import 'package:expense/views/screens/expense_details_screen.dart';
import 'package:inventory/constants/inventory_router_path_const.dart';

import 'package:inventory/views/screens/inventory_screen.dart';
import 'package:inventory/views/screens/inventory_details_screen.dart';
import 'package:order/constants/order_router_path_const.dart';

import 'package:order/views/screens/order_screen.dart';
import 'package:order/views/screens/order_details_screen.dart';
import 'package:order_item/constants/order_item_router_path_const.dart';

import 'package:order_item/views/screens/order_item_screen.dart';
import 'package:order_item/views/screens/order_item_details_screen.dart';
import 'package:refund_transaction/constants/refund_transaction_router_path_const.dart';

import 'package:refund_transaction/views/screens/refund_transaction_screen.dart';
import 'package:refund_transaction/views/screens/refund_transaction_details_screen.dart';
import 'package:revenue/constants/revenue_router_path_const.dart';

import 'package:revenue/views/screens/revenue_screen.dart';
import 'package:revenue/views/screens/revenue_details_screen.dart';
import 'package:sell_transaction/constants/sell_transaction_router_path_const.dart';

import 'package:sell_transaction/views/screens/sell_transaction_screen.dart';
import 'package:sell_transaction/views/screens/sell_transaction_details_screen.dart';
import 'package:customer/views/screens/customer_details_tab_bar_screen.dart';
import 'package:customer/constants/customer_router_path_const.dart';
import 'package:customer/constants/customer_router_path_const.dart';

import 'package:customer/views/screens/customer_screen.dart';
import 'package:customer/views/screens/customer_details_screen.dart';
import 'package:due/constants/due_router_path_const.dart';

import 'package:due/views/screens/due_screen.dart';
import 'package:due/views/screens/due_details_screen.dart';
import 'package:re_payment/constants/re_payment_router_path_const.dart';

import 'package:re_payment/views/screens/re_payment_screen.dart';
import 'package:re_payment/views/screens/re_payment_details_screen.dart';
import 'package:inventory_adjustment/constants/inventory_adjustment_router_path_const.dart';

import 'package:inventory_adjustment/views/screens/inventory_adjustment_screen.dart';
import 'package:inventory_adjustment/views/screens/inventory_adjustment_details_screen.dart';
import 'package:payment_ref/constants/payment_ref_router_path_const.dart';

import 'package:payment_ref/views/screens/payment_ref_screen.dart';
import 'package:payment_ref/views/screens/payment_ref_details_screen.dart';
import 'package:product/constants/product_router_path_const.dart';

import 'package:product/views/screens/product_screen.dart';
import 'package:product/views/screens/product_details_screen.dart';
import 'package:batch/constants/batch_router_path_const.dart';

import 'package:batch/views/screens/batch_screen.dart';
import 'package:batch/views/screens/batch_details_screen.dart';
import 'package:product_revenue/constants/product_revenue_router_path_const.dart';

import 'package:product_revenue/views/screens/product_revenue_screen.dart';
import 'package:product_revenue/views/screens/product_revenue_details_screen.dart';
import 'package:review/constants/review_router_path_const.dart';

import 'package:review/views/screens/review_screen.dart';
import 'package:review/views/screens/review_details_screen.dart';
import 'package:selling_unit_revenue/constants/selling_unit_revenue_router_path_const.dart';

import 'package:selling_unit_revenue/views/screens/selling_unit_revenue_screen.dart';
import 'package:selling_unit_revenue/views/screens/selling_unit_revenue_details_screen.dart';
import 'package:staff/constants/staff_router_path_const.dart';

import 'package:staff/views/screens/staff_screen.dart';
import 'package:staff/views/screens/staff_details_screen.dart';
import 'package:salary/constants/salary_router_path_const.dart';

import 'package:salary/views/screens/salary_screen.dart';
import 'package:salary/views/screens/salary_details_screen.dart';
import 'package:attendance/constants/attendance_router_path_const.dart';

import 'package:attendance/views/screens/attendance_screen.dart';
import 'package:attendance/views/screens/attendance_details_screen.dart';
import 'package:subscription/constants/subscription_router_path_const.dart';

import 'package:subscription/views/screens/subscription_screen.dart';
import 'package:subscription/views/screens/subscription_details_screen.dart';
import 'package:shop_category/constants/shop_category_router_path_const.dart';

import 'package:shop_category/views/screens/shop_category_screen.dart';
import 'package:shop_category/views/screens/shop_category_details_screen.dart';
import 'package:product_category/constants/product_category_router_path_const.dart';

import 'package:product_category/views/screens/product_category_screen.dart';
import 'package:product_category/views/screens/product_category_details_screen.dart';
import 'package:product_sub_category/constants/product_sub_category_router_path_const.dart';

import 'package:product_sub_category/views/screens/product_sub_category_screen.dart';
import 'package:product_sub_category/views/screens/product_sub_category_details_screen.dart';
import 'package:shop_profile/constants/shop_profile_router_path_const.dart';

import 'package:shop_profile/views/screens/shop_profile_screen.dart';
import 'package:shop_profile/views/screens/shop_profile_details_screen.dart';
import 'package:subscription_plan/constants/subscription_plan_router_path_const.dart';

import 'package:subscription_plan/views/screens/subscription_plan_screen.dart';
import 'package:subscription_plan/views/screens/subscription_plan_details_screen.dart';
import 'package:system_announcement/constants/system_announcement_router_path_const.dart';

import 'package:system_announcement/views/screens/system_announcement_screen.dart';
import 'package:system_announcement/views/screens/system_announcement_details_screen.dart';
import 'package:user/constants/user_router_path_const.dart';

import 'package:user/views/screens/user_screen.dart';
import 'package:user/views/screens/user_details_screen.dart';
import 'package:cart/constants/cart_router_path_const.dart';

import 'package:cart/views/screens/cart_screen.dart';
import 'package:cart/views/screens/cart_details_screen.dart';
import 'package:cart_item/constants/cart_item_router_path_const.dart';

import 'package:cart_item/views/screens/cart_item_screen.dart';
import 'package:cart_item/views/screens/cart_item_details_screen.dart';
import 'package:delivery_address/constants/delivery_address_router_path_const.dart';

import 'package:delivery_address/views/screens/delivery_address_screen.dart';
import 'package:delivery_address/views/screens/delivery_address_details_screen.dart';
import 'package:favourite_shop/constants/favourite_shop_router_path_const.dart';

import 'package:favourite_shop/views/screens/favourite_shop_screen.dart';
import 'package:favourite_shop/views/screens/favourite_shop_details_screen.dart';
import 'package:notification/constants/notification_router_path_const.dart';

import 'package:notification/views/screens/notification_screen.dart';
import 'package:notification/views/screens/notification_details_screen.dart';
import 'package:referral/constants/referral_router_path_const.dart';

import 'package:referral/views/screens/referral_screen.dart';
import 'package:referral/views/screens/referral_details_screen.dart';
import 'package:support_ticket/constants/support_ticket_router_path_const.dart';

import 'package:support_ticket/views/screens/support_ticket_screen.dart';
import 'package:support_ticket/views/screens/support_ticket_details_screen.dart';
import 'package:wishlist/constants/wishlist_router_path_const.dart';

import 'package:wishlist/views/screens/wishlist_screen.dart';
import 'package:wishlist/views/screens/wishlist_details_screen.dart';
import 'package:withdrawal_request/constants/withdrawal_request_router_path_const.dart';

import 'package:withdrawal_request/views/screens/withdrawal_request_screen.dart';
import 'package:withdrawal_request/views/screens/withdrawal_request_details_screen.dart';

class AppRouterGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      /// ------- root land ---------
      case RouterPathConst.rootLandRoute:
        return MaterialPageRoute(builder: (_) => const RootLandScreen());

      /// ------- intro ---------
      case IntroRouterPathConst.introLandRoute:
        return MaterialPageRoute(builder: (_) => const IntroScreen());

      /// ------- auth ---------
      case AuthRouterPathConst.signUpPageRoute:
        return MaterialPageRoute(builder: (_) => const SignUpScreen());
      case AuthRouterPathConst.signInPageRoute:
        return MaterialPageRoute(builder: (_) => const SignInScreen());

      // case AuthRouterPathConst.resetPasswordRoute:
      //   return MaterialPageRoute(builder: (_) => const ResetPasswordScreen());
      case AuthRouterPathConst.forgetPasswordRoute:
        return MaterialPageRoute(builder: (_) => const ForgetPasswordScreen());
      case AuthRouterPathConst.forgetPasswordLinkSentRoute:
        return MaterialPageRoute(
            builder: (_) => const ForgetPasswordLinkSentScreen());

      case AuthRouterPathConst.otpInputPageRoute:
        final String mobile = settings.arguments as String? ?? "";
        return MaterialPageRoute(
            builder: (_) => OtpInputScreen(mobile: mobile));

      case AuthRouterPathConst.mobileNumberInputPageRoute:
        return MaterialPageRoute(
            builder: (_) => const MobileNumberInputScreen());

      /// -------- Drawer ---------
      case DrawerRouterPathConst.userProfileSettingRoute:
        return MaterialPageRoute(
            builder: (_) => const UserProfileSettingScreen());

      /// ------- Contact Info About Us / Contact Us ---------
      case AboutUsRouterPathConst.aboutUsRoute:
        return MaterialPageRoute(builder: (_) => const AboutUsScreen());
      case ContactUsRouterPathConst.contactUsRoute:
        return MaterialPageRoute(builder: (_) => const ContactUsScreen());

      case RouterPathConst.homePageRoute:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      /// ----- Todo! add Features Router ------
      case RiderHomeRouterPathConst.riderHomeBottomNavBarScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const RiderHomeBottomNavBarScreen());
      case AdminHomeRouterPathConst.adminHomeBottomNavBarScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const AdminHomeBottomNavBarScreen());
      case ShopHomeRouterPathConst.shopHomeBottomNavBarScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const ShopHomeBottomNavBarScreen());
      case CustomerHomeRouterPathConst.customerHomeBottomNavBarScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const CustomerHomeBottomNavBarScreen());

      case ActivityLogRouterPathConst.activityLogScreenRoute:
        return MaterialPageRoute(builder: (_) => const ActivityLogScreen());
      case ActivityLogRouterPathConst.activityLogDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const ActivityLogDetailsScreen());

      case AdminRouterPathConst.adminScreenRoute:
        return MaterialPageRoute(builder: (_) => const AdminScreen());
      case AdminRouterPathConst.adminDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const AdminDetailsScreen());

      case ChatRouterPathConst.chatScreenRoute:
        return MaterialPageRoute(builder: (_) => const ChatScreen());
      case ChatRouterPathConst.chatDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const ChatDetailsScreen());

      case MessageRouterPathConst.messageScreenRoute:
        return MaterialPageRoute(builder: (_) => const MessageScreen());
      case MessageRouterPathConst.messageDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const MessageDetailsScreen());

      case CommissionRuleRouterPathConst.commissionRuleScreenRoute:
        return MaterialPageRoute(builder: (_) => const CommissionRuleScreen());
      case CommissionRuleRouterPathConst.commissionRuleDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const CommissionRuleDetailsScreen());

      case IssueRouterPathConst.issueScreenRoute:
        return MaterialPageRoute(builder: (_) => const IssueScreen());
      case IssueRouterPathConst.issueDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const IssueDetailsScreen());

      case MeasurementRouterPathConst.measurementScreenRoute:
        return MaterialPageRoute(builder: (_) => const MeasurementScreen());
      case MeasurementRouterPathConst.measurementDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const MeasurementDetailsScreen());

      case UnitRouterPathConst.unitScreenRoute:
        return MaterialPageRoute(builder: (_) => const UnitScreen());
      case UnitRouterPathConst.unitDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const UnitDetailsScreen());

      case PaymentRouterPathConst.paymentScreenRoute:
        return MaterialPageRoute(builder: (_) => const PaymentScreen());
      case PaymentRouterPathConst.paymentDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const PaymentDetailsScreen());

      case PaymentTransactionRouterPathConst.paymentTransactionScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const PaymentTransactionScreen());
      case PaymentTransactionRouterPathConst
          .paymentTransactionDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const PaymentTransactionDetailsScreen());

      case RiderRouterPathConst.riderScreenRoute:
        return MaterialPageRoute(builder: (_) => const RiderScreen());
      case RiderRouterPathConst.riderDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const RiderDetailsScreen());

      case DeliveryHistoryRouterPathConst.deliveryHistoryScreenRoute:
        return MaterialPageRoute(builder: (_) => const DeliveryHistoryScreen());
      case DeliveryHistoryRouterPathConst.deliveryHistoryDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const DeliveryHistoryDetailsScreen());

      case DocumentRouterPathConst.documentScreenRoute:
        return MaterialPageRoute(builder: (_) => const DocumentScreen());
      case DocumentRouterPathConst.documentDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const DocumentDetailsScreen());

      case EarningRouterPathConst.earningScreenRoute:
        return MaterialPageRoute(builder: (_) => const EarningScreen());
      case EarningRouterPathConst.earningDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const EarningDetailsScreen());

      case ShiftRouterPathConst.shiftScreenRoute:
        return MaterialPageRoute(builder: (_) => const ShiftScreen());
      case ShiftRouterPathConst.shiftDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const ShiftDetailsScreen());

      case ShopRouterPathConst.shopScreenRoute:
        return MaterialPageRoute(builder: (_) => const ShopScreen());
      case ShopRouterPathConst.shopDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const ShopDetailsScreen());

      case BranchRouterPathConst.branchScreenRoute:
        return MaterialPageRoute(builder: (_) => const BranchScreen());
      case BranchRouterPathConst.branchDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const BranchDetailsScreen());

      case BatchLossRouterPathConst.batchLossScreenRoute:
        return MaterialPageRoute(builder: (_) => const BatchLossScreen());
      case BatchLossRouterPathConst.batchLossDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const BatchLossDetailsScreen());

      case CashRouterPathConst.cashScreenRoute:
        return MaterialPageRoute(builder: (_) => const CashScreen());
      case CashRouterPathConst.cashDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const CashDetailsScreen());

      case DeliveryRouterPathConst.deliveryScreenRoute:
        return MaterialPageRoute(builder: (_) => const DeliveryScreen());
      case DeliveryRouterPathConst.deliveryDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const DeliveryDetailsScreen());

      case DeliveryItemRouterPathConst.deliveryItemScreenRoute:
        return MaterialPageRoute(builder: (_) => const DeliveryItemScreen());
      case DeliveryItemRouterPathConst.deliveryItemDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const DeliveryItemDetailsScreen());

      case ExpenseRouterPathConst.expenseScreenRoute:
        return MaterialPageRoute(builder: (_) => const ExpenseScreen());
      case ExpenseRouterPathConst.expenseDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const ExpenseDetailsScreen());

      case InventoryRouterPathConst.inventoryScreenRoute:
        return MaterialPageRoute(builder: (_) => const InventoryScreen());
      case InventoryRouterPathConst.inventoryDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const InventoryDetailsScreen());

      case OrderRouterPathConst.orderScreenRoute:
        return MaterialPageRoute(builder: (_) => const OrderScreen());
      case OrderRouterPathConst.orderDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const OrderDetailsScreen());

      case OrderItemRouterPathConst.orderItemScreenRoute:
        return MaterialPageRoute(builder: (_) => const OrderItemScreen());
      case OrderItemRouterPathConst.orderItemDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const OrderItemDetailsScreen());

      case RefundTransactionRouterPathConst.refundTransactionScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const RefundTransactionScreen());
      case RefundTransactionRouterPathConst.refundTransactionDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const RefundTransactionDetailsScreen());

      case RevenueRouterPathConst.revenueScreenRoute:
        return MaterialPageRoute(builder: (_) => const RevenueScreen());
      case RevenueRouterPathConst.revenueDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const RevenueDetailsScreen());

      case SellTransactionRouterPathConst.sellTransactionScreenRoute:
        return MaterialPageRoute(builder: (_) => const SellTransactionScreen());
      case SellTransactionRouterPathConst.sellTransactionDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const SellTransactionDetailsScreen());
      case RouterPathConst.customerDetailsTabBarScreen:
        return MaterialPageRoute(
            builder: (_) => const CustomerDetailsTabBarScreen());

      case CustomerRouterPathConst.customerScreenRoute:
        return MaterialPageRoute(builder: (_) => const CustomerScreen());
      case CustomerRouterPathConst.customerDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const CustomerDetailsScreen());

      case DueRouterPathConst.dueScreenRoute:
        return MaterialPageRoute(builder: (_) => const DueScreen());
      case DueRouterPathConst.dueDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const DueDetailsScreen());

      case RePaymentRouterPathConst.rePaymentScreenRoute:
        return MaterialPageRoute(builder: (_) => const RePaymentScreen());
      case RePaymentRouterPathConst.rePaymentDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const RePaymentDetailsScreen());

      case InventoryAdjustmentRouterPathConst.inventoryAdjustmentScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const InventoryAdjustmentScreen());
      case InventoryAdjustmentRouterPathConst
          .inventoryAdjustmentDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const InventoryAdjustmentDetailsScreen());

      case PaymentRefRouterPathConst.paymentRefScreenRoute:
        return MaterialPageRoute(builder: (_) => const PaymentRefScreen());
      case PaymentRefRouterPathConst.paymentRefDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const PaymentRefDetailsScreen());

      case ProductRouterPathConst.productScreenRoute:
        return MaterialPageRoute(builder: (_) => const ProductScreen());
      case ProductRouterPathConst.productDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const ProductDetailsScreen());

      case BatchRouterPathConst.batchScreenRoute:
        return MaterialPageRoute(builder: (_) => const BatchScreen());
      case BatchRouterPathConst.batchDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const BatchDetailsScreen());

      case ProductRevenueRouterPathConst.productRevenueScreenRoute:
        return MaterialPageRoute(builder: (_) => const ProductRevenueScreen());
      case ProductRevenueRouterPathConst.productRevenueDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const ProductRevenueDetailsScreen());

      case ReviewRouterPathConst.reviewScreenRoute:
        return MaterialPageRoute(builder: (_) => const ReviewScreen());
      case ReviewRouterPathConst.reviewDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const ReviewDetailsScreen());

      case SellingUnitRevenueRouterPathConst.sellingUnitRevenueScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const SellingUnitRevenueScreen());
      case SellingUnitRevenueRouterPathConst
          .sellingUnitRevenueDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const SellingUnitRevenueDetailsScreen());

      case StaffRouterPathConst.staffScreenRoute:
        return MaterialPageRoute(builder: (_) => const StaffScreen());
      case StaffRouterPathConst.staffDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const StaffDetailsScreen());

      case SalaryRouterPathConst.salaryScreenRoute:
        return MaterialPageRoute(builder: (_) => const SalaryScreen());
      case SalaryRouterPathConst.salaryDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const SalaryDetailsScreen());

      case AttendanceRouterPathConst.attendanceScreenRoute:
        return MaterialPageRoute(builder: (_) => const AttendanceScreen());
      case AttendanceRouterPathConst.attendanceDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const AttendanceDetailsScreen());

      case SubscriptionRouterPathConst.subscriptionScreenRoute:
        return MaterialPageRoute(builder: (_) => const SubscriptionScreen());
      case SubscriptionRouterPathConst.subscriptionDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const SubscriptionDetailsScreen());

      case ShopCategoryRouterPathConst.shopCategoryScreenRoute:
        return MaterialPageRoute(builder: (_) => const ShopCategoryScreen());
      case ShopCategoryRouterPathConst.shopCategoryDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const ShopCategoryDetailsScreen());

      case ProductCategoryRouterPathConst.productCategoryScreenRoute:
        return MaterialPageRoute(builder: (_) => const ProductCategoryScreen());
      case ProductCategoryRouterPathConst.productCategoryDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const ProductCategoryDetailsScreen());

      case ProductSubCategoryRouterPathConst.productSubCategoryScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const ProductSubCategoryScreen());
      case ProductSubCategoryRouterPathConst
          .productSubCategoryDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const ProductSubCategoryDetailsScreen());

      case ShopProfileRouterPathConst.shopProfileScreenRoute:
        return MaterialPageRoute(builder: (_) => const ShopProfileScreen());
      case ShopProfileRouterPathConst.shopProfileDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const ShopProfileDetailsScreen());

      case SubscriptionPlanRouterPathConst.subscriptionPlanScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const SubscriptionPlanScreen());
      case SubscriptionPlanRouterPathConst.subscriptionPlanDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const SubscriptionPlanDetailsScreen());

      case SystemAnnouncementRouterPathConst.systemAnnouncementScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const SystemAnnouncementScreen());
      case SystemAnnouncementRouterPathConst
          .systemAnnouncementDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const SystemAnnouncementDetailsScreen());

      case UserRouterPathConst.userScreenRoute:
        return MaterialPageRoute(builder: (_) => const UserScreen());
      case UserRouterPathConst.userDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const UserDetailsScreen());

      case CartRouterPathConst.cartScreenRoute:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case CartRouterPathConst.cartDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const CartDetailsScreen());

      case CartItemRouterPathConst.cartItemScreenRoute:
        return MaterialPageRoute(builder: (_) => const CartItemScreen());
      case CartItemRouterPathConst.cartItemDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const CartItemDetailsScreen());

      case DeliveryAddressRouterPathConst.deliveryAddressScreenRoute:
        return MaterialPageRoute(builder: (_) => const DeliveryAddressScreen());
      case DeliveryAddressRouterPathConst.deliveryAddressDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const DeliveryAddressDetailsScreen());

      case FavouriteShopRouterPathConst.favouriteShopScreenRoute:
        return MaterialPageRoute(builder: (_) => const FavouriteShopScreen());
      case FavouriteShopRouterPathConst.favouriteShopDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const FavouriteShopDetailsScreen());

      case NotificationRouterPathConst.notificationScreenRoute:
        return MaterialPageRoute(builder: (_) => const NotificationScreen());
      case NotificationRouterPathConst.notificationDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const NotificationDetailsScreen());

      case ReferralRouterPathConst.referralScreenRoute:
        return MaterialPageRoute(builder: (_) => const ReferralScreen());
      case ReferralRouterPathConst.referralDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const ReferralDetailsScreen());

      case SupportTicketRouterPathConst.supportTicketScreenRoute:
        return MaterialPageRoute(builder: (_) => const SupportTicketScreen());
      case SupportTicketRouterPathConst.supportTicketDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const SupportTicketDetailsScreen());

      case WishlistRouterPathConst.wishlistScreenRoute:
        return MaterialPageRoute(builder: (_) => const WishlistScreen());
      case WishlistRouterPathConst.wishlistDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const WishlistDetailsScreen());

      case WithdrawalRequestRouterPathConst.withdrawalRequestScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const WithdrawalRequestScreen());
      case WithdrawalRequestRouterPathConst.withdrawalRequestDetailsScreenRoute:
        return MaterialPageRoute(
            builder: (_) => const WithdrawalRequestDetailsScreen());

      // and so on for other routes
      default:
        return MaterialPageRoute<Widget>(
          builder: (BuildContext context) => Scaffold(
            body: Center(child: Text('${settings.name} Page Not Found')),
          ),
        );
    }
  }

  ///Singleton repository
  static final AppRouterGenerator _instance = AppRouterGenerator._internal();

  factory AppRouterGenerator() {
    return _instance;
  }

  AppRouterGenerator._internal();
}
