import 'package:equatable/equatable.dart';

class SubscriptionQuery extends Equatable {
  final String? subscriptionId;

  final String? shopId;

  const SubscriptionQuery({
    this.subscriptionId,
    this.shopId,
  });

  @override
  List<Object?> get props => [
        subscriptionId,
        shopId,
      ];
}
