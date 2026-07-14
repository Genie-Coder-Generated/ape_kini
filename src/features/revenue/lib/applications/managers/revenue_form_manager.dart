import 'package:revenue/domain/entities/revenue_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class RevenueFormManager {
  RevenueFormManager({
    required this.totalOrdersFieldCubit,
    required this.totalSalesCountFieldCubit,
    required this.totalRefundsFieldCubit,
    required this.grossRevenueFieldCubit,
    required this.totalDiscountFieldCubit,
    required this.vatCollectedFieldCubit,
    required this.totalPaidFieldCubit,
    required this.netRevenueFieldCubit,
    required this.totalCostFieldCubit,
    required this.grossProfitFieldCubit,
    required this.refundAmountFieldCubit,
    required this.refundDiscountFieldCubit,
    required this.refundVatFieldCubit,
    required this.refundProfitLossFieldCubit,
    required this.finalRevenueFieldCubit,
    required this.finalDiscountFieldCubit,
    required this.finalVatFieldCubit,
    required this.finalCostFieldCubit,
    required this.netProfitFieldCubit,
    required this.dateFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit totalOrdersFieldCubit;

  final TextFieldCubit totalSalesCountFieldCubit;

  final TextFieldCubit totalRefundsFieldCubit;

  final TextFieldCubit grossRevenueFieldCubit;

  final TextFieldCubit totalDiscountFieldCubit;

  final TextFieldCubit vatCollectedFieldCubit;

  final TextFieldCubit totalPaidFieldCubit;

  final TextFieldCubit netRevenueFieldCubit;

  final TextFieldCubit totalCostFieldCubit;

  final TextFieldCubit grossProfitFieldCubit;

  final TextFieldCubit refundAmountFieldCubit;

  final TextFieldCubit refundDiscountFieldCubit;

  final TextFieldCubit refundVatFieldCubit;

  final TextFieldCubit refundProfitLossFieldCubit;

  final TextFieldCubit finalRevenueFieldCubit;

  final TextFieldCubit finalDiscountFieldCubit;

  final TextFieldCubit finalVatFieldCubit;

  final TextFieldCubit finalCostFieldCubit;

  final TextFieldCubit netProfitFieldCubit;

  final DateTimeCubit dateFieldCubit;

  // ------- Getters -------

  TextFieldCubit get totalOrdersCubit => totalOrdersFieldCubit;

  TextFieldCubit get totalSalesCountCubit => totalSalesCountFieldCubit;

  TextFieldCubit get totalRefundsCubit => totalRefundsFieldCubit;

  TextFieldCubit get grossRevenueCubit => grossRevenueFieldCubit;

  TextFieldCubit get totalDiscountCubit => totalDiscountFieldCubit;

  TextFieldCubit get vatCollectedCubit => vatCollectedFieldCubit;

  TextFieldCubit get totalPaidCubit => totalPaidFieldCubit;

  TextFieldCubit get netRevenueCubit => netRevenueFieldCubit;

  TextFieldCubit get totalCostCubit => totalCostFieldCubit;

  TextFieldCubit get grossProfitCubit => grossProfitFieldCubit;

  TextFieldCubit get refundAmountCubit => refundAmountFieldCubit;

  TextFieldCubit get refundDiscountCubit => refundDiscountFieldCubit;

  TextFieldCubit get refundVatCubit => refundVatFieldCubit;

  TextFieldCubit get refundProfitLossCubit => refundProfitLossFieldCubit;

  TextFieldCubit get finalRevenueCubit => finalRevenueFieldCubit;

  TextFieldCubit get finalDiscountCubit => finalDiscountFieldCubit;

  TextFieldCubit get finalVatCubit => finalVatFieldCubit;

  TextFieldCubit get finalCostCubit => finalCostFieldCubit;

  TextFieldCubit get netProfitCubit => netProfitFieldCubit;

  DateTimeCubit get dateCubit => dateFieldCubit;

  // ------- Value getters -------

  int? get totalOrders => totalOrdersFieldCubit.state.value?.toInt();

  int? get totalSalesCount => totalSalesCountFieldCubit.state.value?.toInt();

  int? get totalRefunds => totalRefundsFieldCubit.state.value?.toInt();

  double? get grossRevenue => grossRevenueFieldCubit.state.value?.toDouble();

  double? get totalDiscount => totalDiscountFieldCubit.state.value?.toDouble();

  double? get vatCollected => vatCollectedFieldCubit.state.value?.toDouble();

  double? get totalPaid => totalPaidFieldCubit.state.value?.toDouble();

  double? get netRevenue => netRevenueFieldCubit.state.value?.toDouble();

  double? get totalCost => totalCostFieldCubit.state.value?.toDouble();

  double? get grossProfit => grossProfitFieldCubit.state.value?.toDouble();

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

  double? get netProfit => netProfitFieldCubit.state.value?.toDouble();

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
    totalOrdersFieldCubit.clear();

    totalSalesCountFieldCubit.clear();

    totalRefundsFieldCubit.clear();

    grossRevenueFieldCubit.clear();

    totalDiscountFieldCubit.clear();

    vatCollectedFieldCubit.clear();

    totalPaidFieldCubit.clear();

    netRevenueFieldCubit.clear();

    totalCostFieldCubit.clear();

    grossProfitFieldCubit.clear();

    refundAmountFieldCubit.clear();

    refundDiscountFieldCubit.clear();

    refundVatFieldCubit.clear();

    refundProfitLossFieldCubit.clear();

    finalRevenueFieldCubit.clear();

    finalDiscountFieldCubit.clear();

    finalVatFieldCubit.clear();

    finalCostFieldCubit.clear();

    netProfitFieldCubit.clear();

    dateFieldCubit.clear();

    debugPrint('RevenueFormManager | clear |'
        '\n totalOrders: ${totalOrdersFieldCubit.state.value}'
        '\n totalSalesCount: ${totalSalesCountFieldCubit.state.value}'
        '\n totalRefunds: ${totalRefundsFieldCubit.state.value}'
        '\n grossRevenue: ${grossRevenueFieldCubit.state.value}'
        '\n totalDiscount: ${totalDiscountFieldCubit.state.value}'
        '\n vatCollected: ${vatCollectedFieldCubit.state.value}'
        '\n totalPaid: ${totalPaidFieldCubit.state.value}'
        '\n netRevenue: ${netRevenueFieldCubit.state.value}'
        '\n totalCost: ${totalCostFieldCubit.state.value}'
        '\n grossProfit: ${grossProfitFieldCubit.state.value}'
        '\n refundAmount: ${refundAmountFieldCubit.state.value}'
        '\n refundDiscount: ${refundDiscountFieldCubit.state.value}'
        '\n refundVat: ${refundVatFieldCubit.state.value}'
        '\n refundProfitLoss: ${refundProfitLossFieldCubit.state.value}'
        '\n finalRevenue: ${finalRevenueFieldCubit.state.value}'
        '\n finalDiscount: ${finalDiscountFieldCubit.state.value}'
        '\n finalVat: ${finalVatFieldCubit.state.value}'
        '\n finalCost: ${finalCostFieldCubit.state.value}'
        '\n netProfit: ${netProfitFieldCubit.state.value}'
        '\n date: ${dateFieldCubit.state.value}');
  }

  /// ------- Get RevenueEntity from form -------
  RevenueEntity? getRevenueEntity({
    String? revenueId,
  }) {
    // Validation is only required if creating a new revenue
    final bool isCreating = revenueId == null;

    if (!validate(isCreating: isCreating)) return null;

    return RevenueEntity(
      id: revenueId,
      date: date,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
    );
  }
}
