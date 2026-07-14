import 'package:shop/domain/entities/shop_metrics_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class ShopMetricsFormManager {
  ShopMetricsFormManager({
    required this.totalOrdersFieldCubit,
    required this.completedOrdersFieldCubit,
    required this.cancelledOrdersFieldCubit,
    required this.totalRevenueFieldCubit,
    required this.totalDueFieldCubit,
    required this.totalProductsFieldCubit,
    required this.totalStaffsFieldCubit,
    required this.storageUsedMBFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit totalOrdersFieldCubit;

  final TextFieldCubit completedOrdersFieldCubit;

  final TextFieldCubit cancelledOrdersFieldCubit;

  final TextFieldCubit totalRevenueFieldCubit;

  final TextFieldCubit totalDueFieldCubit;

  final TextFieldCubit totalProductsFieldCubit;

  final TextFieldCubit totalStaffsFieldCubit;

  final TextFieldCubit storageUsedMBFieldCubit;

  // ------- Getters -------

  TextFieldCubit get totalOrdersCubit => totalOrdersFieldCubit;

  TextFieldCubit get completedOrdersCubit => completedOrdersFieldCubit;

  TextFieldCubit get cancelledOrdersCubit => cancelledOrdersFieldCubit;

  TextFieldCubit get totalRevenueCubit => totalRevenueFieldCubit;

  TextFieldCubit get totalDueCubit => totalDueFieldCubit;

  TextFieldCubit get totalProductsCubit => totalProductsFieldCubit;

  TextFieldCubit get totalStaffsCubit => totalStaffsFieldCubit;

  TextFieldCubit get storageUsedMBCubit => storageUsedMBFieldCubit;

  // ------- Value getters -------

  int? get totalOrders => totalOrdersFieldCubit.state.value?.toInt();

  int? get completedOrders => completedOrdersFieldCubit.state.value?.toInt();

  int? get cancelledOrders => cancelledOrdersFieldCubit.state.value?.toInt();

  double? get totalRevenue => totalRevenueFieldCubit.state.value?.toDouble();

  double? get totalDue => totalDueFieldCubit.state.value?.toDouble();

  int? get totalProducts => totalProductsFieldCubit.state.value?.toInt();

  int? get totalStaffs => totalStaffsFieldCubit.state.value?.toInt();

  int? get storageUsedMB => storageUsedMBFieldCubit.state.value?.toInt();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    totalOrdersFieldCubit.clear();

    completedOrdersFieldCubit.clear();

    cancelledOrdersFieldCubit.clear();

    totalRevenueFieldCubit.clear();

    totalDueFieldCubit.clear();

    totalProductsFieldCubit.clear();

    totalStaffsFieldCubit.clear();

    storageUsedMBFieldCubit.clear();

    debugPrint('ShopMetricsFormManager | clear |'
        '\n totalOrders: ${totalOrdersFieldCubit.state.value}'
        '\n completedOrders: ${completedOrdersFieldCubit.state.value}'
        '\n cancelledOrders: ${cancelledOrdersFieldCubit.state.value}'
        '\n totalRevenue: ${totalRevenueFieldCubit.state.value}'
        '\n totalDue: ${totalDueFieldCubit.state.value}'
        '\n totalProducts: ${totalProductsFieldCubit.state.value}'
        '\n totalStaffs: ${totalStaffsFieldCubit.state.value}'
        '\n storageUsedMB: ${storageUsedMBFieldCubit.state.value}');
  }

  /// ------- Get ShopMetricsEntity from form -------
  ShopMetricsEntity? getShopMetricsEntity({
    String? shopId,
  }) {
    // Validation is only required if creating a new shop
    final bool isCreating = shopId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ShopMetricsEntity(
      totalOrders: totalOrders,
      completedOrders: completedOrders,
      cancelledOrders: cancelledOrders,
      totalRevenue: totalRevenue,
      totalDue: totalDue,
      totalProducts: totalProducts,
      totalStaffs: totalStaffs,
      storageUsedMB: storageUsedMB,
      lastOrderAt: DateTime.now(),
      lastUpdated: DateTime.now(),
    );
  }
}
