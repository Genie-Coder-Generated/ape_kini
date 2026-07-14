import 'package:product_revenue/data/models/product_revenue_model.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';

extension ProductRevenueModelToEntity on ProductRevenueModel {
  ProductRevenueEntity toEntity() {
    return ProductRevenueEntity(
        unitWiseSales: unitWiseSales,
        id: id,
        quantitySoldInBaseUnit: quantitySoldInBaseUnit,
        totalTransactions: totalTransactions,
        totalRefunds: totalRefunds,
        totalRevenue: totalRevenue,
        totalDiscount: totalDiscount,
        totalPaid: totalPaid,
        totalCost: totalCost,
        totalProfit: totalProfit,
        totalVat: totalVat,
        refundAmount: refundAmount,
        refundDiscount: refundDiscount,
        refundVat: refundVat,
        refundProfitLoss: refundProfitLoss,
        finalRevenue: finalRevenue,
        finalDiscount: finalDiscount,
        finalVat: finalVat,
        finalCost: finalCost,
        finalProfit: finalProfit,
        date: date,
        createdAt: createdAt,
        updatedAt: updatedAt);
  }
}

extension ProductRevenueEntityToModel on ProductRevenueEntity {
  ProductRevenueModel toModel() {
    return ProductRevenueModel(
        unitWiseSales: unitWiseSales,
        id: id,
        quantitySoldInBaseUnit: quantitySoldInBaseUnit,
        totalTransactions: totalTransactions,
        totalRefunds: totalRefunds,
        totalRevenue: totalRevenue,
        totalDiscount: totalDiscount,
        totalPaid: totalPaid,
        totalCost: totalCost,
        totalProfit: totalProfit,
        totalVat: totalVat,
        refundAmount: refundAmount,
        refundDiscount: refundDiscount,
        refundVat: refundVat,
        refundProfitLoss: refundProfitLoss,
        finalRevenue: finalRevenue,
        finalDiscount: finalDiscount,
        finalVat: finalVat,
        finalCost: finalCost,
        finalProfit: finalProfit,
        date: date,
        createdAt: createdAt,
        updatedAt: updatedAt);
  }
}
