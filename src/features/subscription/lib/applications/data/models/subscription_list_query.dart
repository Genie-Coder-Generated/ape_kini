import 'package:equatable/equatable.dart';

class SubscriptionListQuery extends Equatable {
  final String? shopId;

  const SubscriptionListQuery({
    this.shopId,
  });

  @override
  List<Object?> get props => [
        shopId,
      ];
}
