import 'package:rider/data/models/rider_model.dart';
import 'package:rider/domain/entities/rider_entity.dart';

extension RiderModelToEntity on RiderModel {
  RiderEntity toEntity() {
    return RiderEntity(
        id: id,
        imgUrl: imgUrl,
        name: name,
        vehicleNumber: vehicleNumber,
        phone: phone,
        currentOrders: currentOrders,
        completedDeliveries: completedDeliveries,
        rating: rating,
        isAvailable: isAvailable,
        cratedAt: cratedAt,
        updatedAt: updatedAt,
        address: address,
        vehicleType: vehicleType);
  }
}

extension RiderEntityToModel on RiderEntity {
  RiderModel toModel() {
    return RiderModel(
        id: id,
        imgUrl: imgUrl,
        name: name,
        vehicleNumber: vehicleNumber,
        phone: phone,
        currentOrders: currentOrders,
        completedDeliveries: completedDeliveries,
        rating: rating,
        isAvailable: isAvailable,
        cratedAt: cratedAt,
        updatedAt: updatedAt,
        address: address,
        vehicleType: vehicleType);
  }
}
