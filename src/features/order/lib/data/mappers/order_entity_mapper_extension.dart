import 'package:order/data/models/order_model.dart';
import 'package:order/domain/entities/order_entity.dart';

extension OrderModelToEntity on OrderModel {
  OrderEntity toEntity() {
    return OrderEntity(
        id: id,
        grandTotal: grandTotal,
        deliveryNote: deliveryNote,
        deliveryPhone: deliveryPhone,
        subTotal: subTotal,
        totalDiscount: totalDiscount,
        totalVat: totalVat,
        deliveryCharge: deliveryCharge,
        paidAmount: paidAmount,
        dueAmount: dueAmount,
        orderedAt: orderedAt,
        updatedAt: updatedAt,
        customer: customer,
        deliveryAddress: deliveryAddress,
        paymentMethod: paymentMethod,
        paymentStatus: paymentStatus,
        orderType: orderType,
        orderStatus: orderStatus);
  }
}

extension OrderEntityToModel on OrderEntity {
  OrderModel toModel() {
    return OrderModel(
        id: id,
        grandTotal: grandTotal,
        deliveryNote: deliveryNote,
        deliveryPhone: deliveryPhone,
        subTotal: subTotal,
        totalDiscount: totalDiscount,
        totalVat: totalVat,
        deliveryCharge: deliveryCharge,
        paidAmount: paidAmount,
        dueAmount: dueAmount,
        orderedAt: orderedAt,
        updatedAt: updatedAt,
        customer: customer,
        deliveryAddress: deliveryAddress,
        paymentMethod: paymentMethod,
        paymentStatus: paymentStatus,
        orderType: orderType,
        orderStatus: orderStatus);
  }
}
