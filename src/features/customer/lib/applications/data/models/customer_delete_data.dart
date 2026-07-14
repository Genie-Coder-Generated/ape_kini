import 'package:equatable/equatable.dart';

class CustomerDeleteData extends Equatable {
  final String customerId;

  final String shopId;
  final String? imgUrl;

  const CustomerDeleteData(
      {required this.customerId, required this.shopId, this.imgUrl});

  @override
  List<Object?> get props => [customerId, shopId, imgUrl];
}
