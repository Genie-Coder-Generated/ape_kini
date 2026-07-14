import 'package:revenue/data/models/revenue_model.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';

extension RevenueModelToEntity on RevenueModel {
  RevenueEntity toEntity() {
    return RevenueEntity(
        id: id,
        totalOrders: totalOrders,
        totalSalesCount: totalSalesCount,
        totalRefunds: totalRefunds,
        grossRevenue: grossRevenue,
        totalDiscount: totalDiscount,
        vatCollected: vatCollected,
        totalPaid: totalPaid,
        netRevenue: netRevenue,
        totalCost: totalCost,
        grossProfit: grossProfit,
        refundAmount: refundAmount,
        refundDiscount: refundDiscount,
        refundVat: refundVat,
        refundProfitLoss: refundProfitLoss,
        finalRevenue: finalRevenue,
        finalDiscount: finalDiscount,
        finalVat: finalVat,
        finalCost: finalCost,
        netProfit: netProfit,
        date: date,
        createdAt: createdAt,
        updatedAt: updatedAt);
  }
}

extension RevenueEntityToModel on RevenueEntity {
  RevenueModel toModel() {
    return RevenueModel(
        id: id,
        totalOrders: totalOrders,
        totalSalesCount: totalSalesCount,
        totalRefunds: totalRefunds,
        grossRevenue: grossRevenue,
        totalDiscount: totalDiscount,
        vatCollected: vatCollected,
        totalPaid: totalPaid,
        netRevenue: netRevenue,
        totalCost: totalCost,
        grossProfit: grossProfit,
        refundAmount: refundAmount,
        refundDiscount: refundDiscount,
        refundVat: refundVat,
        refundProfitLoss: refundProfitLoss,
        finalRevenue: finalRevenue,
        finalDiscount: finalDiscount,
        finalVat: finalVat,
        finalCost: finalCost,
        netProfit: netProfit,
        date: date,
        createdAt: createdAt,
        updatedAt: updatedAt);
  }
}
