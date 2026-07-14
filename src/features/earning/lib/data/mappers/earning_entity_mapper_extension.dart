import 'package:earning/data/models/earning_model.dart';
import 'package:earning/domain/entities/earning_entity.dart';

extension EarningModelToEntity on EarningModel {
  EarningEntity toEntity() {
    return EarningEntity(
        deliveryId: deliveryId,
        orderId: orderId,
        id: id,
        amount: amount,
        processedAt: processedAt,
        createdAt: createdAt,
        earningType: earningType,
        status: status);
  }
}

extension EarningEntityToModel on EarningEntity {
  EarningModel toModel() {
    return EarningModel(
        deliveryId: deliveryId,
        orderId: orderId,
        id: id,
        amount: amount,
        processedAt: processedAt,
        createdAt: createdAt,
        earningType: earningType,
        status: status);
  }
}
