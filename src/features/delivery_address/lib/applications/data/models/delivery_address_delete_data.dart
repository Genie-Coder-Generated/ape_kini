import 'package:equatable/equatable.dart';

class DeliveryAddressDeleteData extends Equatable {
  final String deliveryAddressId;

  final String? imgUrl;

  const DeliveryAddressDeleteData(
      {required this.deliveryAddressId, this.imgUrl});

  @override
  List<Object?> get props => [deliveryAddressId, imgUrl];
}
