import 'package:equatable/equatable.dart';

class SubscriptionDeleteData extends Equatable {
  final String subscriptionId;

  final String shopId;
  final String? imgUrl;

  const SubscriptionDeleteData(
      {required this.subscriptionId, required this.shopId, this.imgUrl});

  @override
  List<Object?> get props => [subscriptionId, shopId, imgUrl];
}
