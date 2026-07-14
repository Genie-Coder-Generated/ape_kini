import 'package:equatable/equatable.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';

class SubscriptionFormData extends Equatable {
  final SubscriptionEntity subscriptionEntity;

  final String shopId;

  const SubscriptionFormData({
    required this.subscriptionEntity,
    required this.shopId,
  });

  @override
  List<Object?> get props => [
        subscriptionEntity,
        shopId,
      ];
}
