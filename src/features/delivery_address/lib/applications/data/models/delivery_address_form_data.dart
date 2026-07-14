import 'package:equatable/equatable.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

class DeliveryAddressFormData extends Equatable {
  final DeliveryAddressEntity deliveryAddressEntity;

  const DeliveryAddressFormData({
    required this.deliveryAddressEntity,
  });

  @override
  List<Object?> get props => [
        deliveryAddressEntity,
      ];
}
