import 'package:sell_transaction/data/models/sell_transaction_model.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';

extension SellTransactionModelToEntity on SellTransactionModel {
  SellTransactionEntity toEntity() {
    return SellTransactionEntity(
        shopId: shopId,
        orderId: orderId,
        productId: productId,
        variantId: variantId,
        batches: batches,
        transactionId: transactionId,
        quantityInSellingUnit: quantityInSellingUnit,
        quantitySoldInBaseUnit: quantitySoldInBaseUnit,
        totalDiscount: totalDiscount,
        offerFreeQuantity: offerFreeQuantity,
        vatAmount: vatAmount,
        grossRevenue: grossRevenue,
        totalPaid: totalPaid,
        totalCost: totalCost,
        profit: profit,
        soldAt: soldAt,
        sellingUnit: sellingUnit,
        customer: customer,
        seller: seller);
  }
}

extension SellTransactionEntityToModel on SellTransactionEntity {
  SellTransactionModel toModel() {
    return SellTransactionModel(
        shopId: shopId,
        orderId: orderId,
        productId: productId,
        variantId: variantId,
        batches: batches,
        transactionId: transactionId,
        quantityInSellingUnit: quantityInSellingUnit,
        quantitySoldInBaseUnit: quantitySoldInBaseUnit,
        totalDiscount: totalDiscount,
        offerFreeQuantity: offerFreeQuantity,
        vatAmount: vatAmount,
        grossRevenue: grossRevenue,
        totalPaid: totalPaid,
        totalCost: totalCost,
        profit: profit,
        soldAt: soldAt,
        sellingUnit: sellingUnit,
        customer: customer,
        seller: seller);
  }
}
