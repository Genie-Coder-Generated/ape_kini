import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';

import 'package:data_parser/data_parser.dart';

class ProductRevenueFormManager {
  ProductRevenueFormManager({
    required this.quantitySoldInBaseUnitFieldCubit,
    required this.totalTransactionsFieldCubit,
    required this.totalRefundsFieldCubit,
    required this.totalRevenueFieldCubit,
    required this.totalDiscountFieldCubit,
    required this.totalPaidFieldCubit,
    required this.totalCostFieldCubit,
    required this.totalProfitFieldCubit,
    required this.totalVatFieldCubit,
    required this.refundAmountFieldCubit,
    required this.refundDiscountFieldCubit,
    required this.refundVatFieldCubit,
    required this.refundProfitLossFieldCubit,
    required this.finalRevenueFieldCubit,
    required this.finalDiscountFieldCubit,
    required this.finalVatFieldCubit,
    required this.finalCostFieldCubit,
    required this.finalProfitFieldCubit,
    required this.dateFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit quantitySoldInBaseUnitFieldCubit;

  final TextFieldCubit totalTransactionsFieldCubit;

  final TextFieldCubit totalRefundsFieldCubit;

  final TextFieldCubit totalRevenueFieldCubit;

  final TextFieldCubit totalDiscountFieldCubit;

  final TextFieldCubit totalPaidFieldCubit;

  final TextFieldCubit totalCostFieldCubit;

  final TextFieldCubit totalProfitFieldCubit;

  final TextFieldCubit totalVatFieldCubit;

  final TextFieldCubit refundAmountFieldCubit;

  final TextFieldCubit refundDiscountFieldCubit;

  final TextFieldCubit refundVatFieldCubit;

  final TextFieldCubit refundProfitLossFieldCubit;

  final TextFieldCubit finalRevenueFieldCubit;

  final TextFieldCubit finalDiscountFieldCubit;

  final TextFieldCubit finalVatFieldCubit;

  final TextFieldCubit finalCostFieldCubit;

  final TextFieldCubit finalProfitFieldCubit;

  final DateTimeCubit dateFieldCubit;

  // ------- Getters -------

  TextFieldCubit get quantitySoldInBaseUnitCubit =>
      quantitySoldInBaseUnitFieldCubit;

  TextFieldCubit get totalTransactionsCubit => totalTransactionsFieldCubit;

  TextFieldCubit get totalRefundsCubit => totalRefundsFieldCubit;

  TextFieldCubit get totalRevenueCubit => totalRevenueFieldCubit;

  TextFieldCubit get totalDiscountCubit => totalDiscountFieldCubit;

  TextFieldCubit get totalPaidCubit => totalPaidFieldCubit;

  TextFieldCubit get totalCostCubit => totalCostFieldCubit;

  TextFieldCubit get totalProfitCubit => totalProfitFieldCubit;

  TextFieldCubit get totalVatCubit => totalVatFieldCubit;

  TextFieldCubit get refundAmountCubit => refundAmountFieldCubit;

  TextFieldCubit get refundDiscountCubit => refundDiscountFieldCubit;

  TextFieldCubit get refundVatCubit => refundVatFieldCubit;

  TextFieldCubit get refundProfitLossCubit => refundProfitLossFieldCubit;

  TextFieldCubit get finalRevenueCubit => finalRevenueFieldCubit;

  TextFieldCubit get finalDiscountCubit => finalDiscountFieldCubit;

  TextFieldCubit get finalVatCubit => finalVatFieldCubit;

  TextFieldCubit get finalCostCubit => finalCostFieldCubit;

  TextFieldCubit get finalProfitCubit => finalProfitFieldCubit;

  DateTimeCubit get dateCubit => dateFieldCubit;

  // ------- Value getters -------

  double? get quantitySoldInBaseUnit =>
      quantitySoldInBaseUnitFieldCubit.state.value?.toDouble();

  int? get totalTransactions =>
      totalTransactionsFieldCubit.state.value?.toInt();

  int? get totalRefunds => totalRefundsFieldCubit.state.value?.toInt();

  double? get totalRevenue => totalRevenueFieldCubit.state.value?.toDouble();

  double? get totalDiscount => totalDiscountFieldCubit.state.value?.toDouble();

  double? get totalPaid => totalPaidFieldCubit.state.value?.toDouble();

  double? get totalCost => totalCostFieldCubit.state.value?.toDouble();

  double? get totalProfit => totalProfitFieldCubit.state.value?.toDouble();

  double? get totalVat => totalVatFieldCubit.state.value?.toDouble();

  double? get refundAmount => refundAmountFieldCubit.state.value?.toDouble();

  double? get refundDiscount =>
      refundDiscountFieldCubit.state.value?.toDouble();

  double? get refundVat => refundVatFieldCubit.state.value?.toDouble();

  double? get refundProfitLoss =>
      refundProfitLossFieldCubit.state.value?.toDouble();

  double? get finalRevenue => finalRevenueFieldCubit.state.value?.toDouble();

  double? get finalDiscount => finalDiscountFieldCubit.state.value?.toDouble();

  double? get finalVat => finalVatFieldCubit.state.value?.toDouble();

  double? get finalCost => finalCostFieldCubit.state.value?.toDouble();

  double? get finalProfit => finalProfitFieldCubit.state.value?.toDouble();

  DateTime? get date => dateFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    quantitySoldInBaseUnitFieldCubit.clear();

    totalTransactionsFieldCubit.clear();

    totalRefundsFieldCubit.clear();

    totalRevenueFieldCubit.clear();

    totalDiscountFieldCubit.clear();

    totalPaidFieldCubit.clear();

    totalCostFieldCubit.clear();

    totalProfitFieldCubit.clear();

    totalVatFieldCubit.clear();

    refundAmountFieldCubit.clear();

    refundDiscountFieldCubit.clear();

    refundVatFieldCubit.clear();

    refundProfitLossFieldCubit.clear();

    finalRevenueFieldCubit.clear();

    finalDiscountFieldCubit.clear();

    finalVatFieldCubit.clear();

    finalCostFieldCubit.clear();

    finalProfitFieldCubit.clear();

    dateFieldCubit.clear();

    debugPrint('ProductRevenueFormManager | clear |'
        '\n quantitySoldInBaseUnit: ${quantitySoldInBaseUnitFieldCubit.state.value}'
        '\n totalTransactions: ${totalTransactionsFieldCubit.state.value}'
        '\n totalRefunds: ${totalRefundsFieldCubit.state.value}'
        '\n totalRevenue: ${totalRevenueFieldCubit.state.value}'
        '\n totalDiscount: ${totalDiscountFieldCubit.state.value}'
        '\n totalPaid: ${totalPaidFieldCubit.state.value}'
        '\n totalCost: ${totalCostFieldCubit.state.value}'
        '\n totalProfit: ${totalProfitFieldCubit.state.value}'
        '\n totalVat: ${totalVatFieldCubit.state.value}'
        '\n refundAmount: ${refundAmountFieldCubit.state.value}'
        '\n refundDiscount: ${refundDiscountFieldCubit.state.value}'
        '\n refundVat: ${refundVatFieldCubit.state.value}'
        '\n refundProfitLoss: ${refundProfitLossFieldCubit.state.value}'
        '\n finalRevenue: ${finalRevenueFieldCubit.state.value}'
        '\n finalDiscount: ${finalDiscountFieldCubit.state.value}'
        '\n finalVat: ${finalVatFieldCubit.state.value}'
        '\n finalCost: ${finalCostFieldCubit.state.value}'
        '\n finalProfit: ${finalProfitFieldCubit.state.value}'
        '\n date: ${dateFieldCubit.state.value}');
  }

  /// ------- Get ProductRevenueEntity from form -------
  ProductRevenueEntity? getProductRevenueEntity({
    String? productRevenueId,
  }) {
    // Validation is only required if creating a new productRevenue
    final bool isCreating = productRevenueId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ProductRevenueEntity(
      id: productRevenueId,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
    );
  }
}
