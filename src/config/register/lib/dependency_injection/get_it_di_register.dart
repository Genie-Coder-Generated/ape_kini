import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:reusable_editor/config/dependency_injection/register_input_fields_get_it_di.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:register/dependency_injection/register_common_service_get_it_di.dart';
import 'package:language_translator/language_translator.dart';
import 'package:user/config/dependency_injection/register_user_get_it_di.dart';

import 'package:firestore_db_impl/config/dependency_injection/register_fire_store_data_source_service_get_it_di.dart';
import 'package:image_uploader/image_uploader.dart';

import 'package:auth/config/dependency_injection/register_auth_get_it_di.dart';

import 'package:intro/config/dependency_injection/register_intro_get_it_di.dart';

import 'package:location_reader/config/di/register_location_service_get_it_di.dart';

import 'package:theme_setting/config/dependency_injection/theme_setting_get_it_register.dart';

import 'package:drawer/config/dependency_injection/register_drawer_get_it_di.dart';

import 'package:bottom_navigation/bottom_navigation.dart';

/// ----- Todo! add Features Import ------

import 'package:purchase_order/config/dependency_injection/register_purchase_order_get_it_di.dart';

import 'package:product_review/config/dependency_injection/register_product_review_get_it_di.dart';

import 'package:supplier/config/dependency_injection/register_supplier_get_it_di.dart';

import 'package:common/config/dependency_injection/register_common_get_it_di.dart';

import 'package:activity_log/config/dependency_injection/register_activity_log_get_it_di.dart';

import 'package:admin/config/dependency_injection/register_admin_get_it_di.dart';

import 'package:chat/config/dependency_injection/register_chat_get_it_di.dart';

import 'package:message/config/dependency_injection/register_message_get_it_di.dart';

import 'package:commission_rule/config/dependency_injection/register_commission_rule_get_it_di.dart';

import 'package:issue/config/dependency_injection/register_issue_get_it_di.dart';

import 'package:measurement/config/dependency_injection/register_measurement_get_it_di.dart';

import 'package:unit/config/dependency_injection/register_unit_get_it_di.dart';

import 'package:payment/config/dependency_injection/register_payment_get_it_di.dart';

import 'package:payment_transaction/config/dependency_injection/register_payment_transaction_get_it_di.dart';

import 'package:rider/config/dependency_injection/register_rider_get_it_di.dart';

import 'package:delivery_history/config/dependency_injection/register_delivery_history_get_it_di.dart';

import 'package:document/config/dependency_injection/register_document_get_it_di.dart';

import 'package:earning/config/dependency_injection/register_earning_get_it_di.dart';

import 'package:shift/config/dependency_injection/register_shift_get_it_di.dart';

import 'package:shop/config/dependency_injection/register_shop_get_it_di.dart';

import 'package:branch/config/dependency_injection/register_branch_get_it_di.dart';

import 'package:batch_loss/config/dependency_injection/register_batch_loss_get_it_di.dart';

import 'package:cash/config/dependency_injection/register_cash_get_it_di.dart';

import 'package:delivery/config/dependency_injection/register_delivery_get_it_di.dart';

import 'package:delivery_item/config/dependency_injection/register_delivery_item_get_it_di.dart';

import 'package:expense/config/dependency_injection/register_expense_get_it_di.dart';

import 'package:inventory/config/dependency_injection/register_inventory_get_it_di.dart';

import 'package:order/config/dependency_injection/register_order_get_it_di.dart';

import 'package:order_item/config/dependency_injection/register_order_item_get_it_di.dart';

import 'package:refund_transaction/config/dependency_injection/register_refund_transaction_get_it_di.dart';

import 'package:revenue/config/dependency_injection/register_revenue_get_it_di.dart';

import 'package:sell_transaction/config/dependency_injection/register_sell_transaction_get_it_di.dart';

import 'package:customer/config/dependency_injection/register_customer_get_it_di.dart';

import 'package:due/config/dependency_injection/register_due_get_it_di.dart';

import 'package:re_payment/config/dependency_injection/register_re_payment_get_it_di.dart';

import 'package:inventory_adjustment/config/dependency_injection/register_inventory_adjustment_get_it_di.dart';

import 'package:payment_ref/config/dependency_injection/register_payment_ref_get_it_di.dart';

import 'package:product/config/dependency_injection/register_product_get_it_di.dart';

import 'package:batch/config/dependency_injection/register_batch_get_it_di.dart';

import 'package:product_revenue/config/dependency_injection/register_product_revenue_get_it_di.dart';

import 'package:review/config/dependency_injection/register_review_get_it_di.dart';

import 'package:selling_unit_revenue/config/dependency_injection/register_selling_unit_revenue_get_it_di.dart';

import 'package:staff/config/dependency_injection/register_staff_get_it_di.dart';

import 'package:salary/config/dependency_injection/register_salary_get_it_di.dart';

import 'package:attendance/config/dependency_injection/register_attendance_get_it_di.dart';

import 'package:subscription/config/dependency_injection/register_subscription_get_it_di.dart';

import 'package:shop_category/config/dependency_injection/register_shop_category_get_it_di.dart';

import 'package:product_category/config/dependency_injection/register_product_category_get_it_di.dart';

import 'package:product_sub_category/config/dependency_injection/register_product_sub_category_get_it_di.dart';

import 'package:shop_profile/config/dependency_injection/register_shop_profile_get_it_di.dart';

import 'package:subscription_plan/config/dependency_injection/register_subscription_plan_get_it_di.dart';

import 'package:system_announcement/config/dependency_injection/register_system_announcement_get_it_di.dart';

import 'package:cart/config/dependency_injection/register_cart_get_it_di.dart';

import 'package:cart_item/config/dependency_injection/register_cart_item_get_it_di.dart';

import 'package:delivery_address/config/dependency_injection/register_delivery_address_get_it_di.dart';

import 'package:favourite_shop/config/dependency_injection/register_favourite_shop_get_it_di.dart';

import 'package:notification/config/dependency_injection/register_notification_get_it_di.dart';

import 'package:referral/config/dependency_injection/register_referral_get_it_di.dart';

import 'package:support_ticket/config/dependency_injection/register_support_ticket_get_it_di.dart';

import 'package:wishlist/config/dependency_injection/register_wishlist_get_it_di.dart';

import 'package:withdrawal_request/config/dependency_injection/register_withdrawal_request_get_it_di.dart';

Future<void> registerGetItDI() async {
  try {
    debugPrint('registerGetItDI | registered');

    /// Rules:
    /// regLazy
    /// Todo! Service & Repo: sl.registerLazySingleton<IClass>(() => ClassImpl(sl()));
    // Todo! Usecase: sl.registerLazySingleton<UseCaseName>(() => UseCaseName(sl()));

    /// regFact
    /// Todo! Bloc & Cubit: sl.registerFactory(() => BlocClass());

    /// Services

    /// Repositories

    /// Use Cases

    /// View Models
    ///
    /// ---------------- Init -----------------
    /// ---------------- Set Data Source Type ----------------

    registerFireStoreDataSourceServiceGetItDI();

    /// -----------------Image / File ------------------
    fileRegisterGetItDIFireStorageDataSource();

    /// ----------------- Auth Features ------------------

    registerUserGetItDI();

    registerAuthGetItDI();

    /// ----------------- Common Features ------------------
    languageSettingGetItRegister();

    /// ----------------- Theme Setting --------------
    themeSettingGetItRegister();

    // /// ----------------- Intro --------------
    registerIntroGetItDi();

    /// -----------------Drawer------------------
    registerDrawerGetItDI();

    /// ----------------- ViewModels ------------------
    registerCommonServiceGetItDI();
    registerInputFieldsGetItDI();

    registerLocationServiceGetItDi();

    registerBottomNavigationGetItDI();

    /// ----- Todo! add Features GetIt DI ------

    registerPurchaseOrderGetItDI();

    registerProductReviewGetItDI();

    registerSupplierGetItDI();

    registerCommonGetItDI();

    registerActivityLogGetItDI();

    registerAdminGetItDI();

    registerChatGetItDI();

    registerMessageGetItDI();

    registerCommissionRuleGetItDI();

    registerIssueGetItDI();

    registerMeasurementGetItDI();

    registerUnitGetItDI();

    registerPaymentGetItDI();

    registerPaymentTransactionGetItDI();

    registerRiderGetItDI();

    registerDeliveryHistoryGetItDI();

    registerDocumentGetItDI();

    registerEarningGetItDI();

    registerShiftGetItDI();

    registerShopGetItDI();

    registerBranchGetItDI();

    registerBatchLossGetItDI();

    registerCashGetItDI();

    registerDeliveryGetItDI();

    registerDeliveryItemGetItDI();

    registerExpenseGetItDI();

    registerInventoryGetItDI();

    registerOrderGetItDI();

    registerOrderItemGetItDI();

    registerRefundTransactionGetItDI();

    registerRevenueGetItDI();

    registerSellTransactionGetItDI();

    registerCustomerGetItDI();

    registerDueGetItDI();

    registerRePaymentGetItDI();

    registerInventoryAdjustmentGetItDI();

    registerPaymentRefGetItDI();

    registerProductGetItDI();

    registerBatchGetItDI();

    registerProductRevenueGetItDI();

    registerReviewGetItDI();

    registerSellingUnitRevenueGetItDI();

    registerStaffGetItDI();

    registerSalaryGetItDI();

    registerAttendanceGetItDI();

    registerSubscriptionGetItDI();

    registerShopCategoryGetItDI();

    registerProductCategoryGetItDI();

    registerProductSubCategoryGetItDI();

    registerShopProfileGetItDI();

    registerSubscriptionPlanGetItDI();

    registerSystemAnnouncementGetItDI();

    registerCartGetItDI();

    registerCartItemGetItDI();

    registerDeliveryAddressGetItDI();

    registerFavouriteShopGetItDI();

    registerNotificationGetItDI();

    registerReferralGetItDI();

    registerSupportTicketGetItDI();

    registerWishlistGetItDI();

    registerWithdrawalRequestGetItDI();

    // registerProfileGetItDI();
  } catch (e) {
    debugPrint('registerGetItDI | error: $e');
  }
}
