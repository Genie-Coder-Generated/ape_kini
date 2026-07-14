import 'package:equatable/equatable.dart';

class DeliveryAddressQuery extends Equatable {
  final String? deliveryAddressId;

  const DeliveryAddressQuery({
    this.deliveryAddressId,
  });

  @override
  List<Object?> get props => [
        deliveryAddressId,
      ];
}
