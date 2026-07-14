import 'package:equatable/equatable.dart';

class SubscriptionPlanDeleteData extends Equatable {
  final String subscriptionPlanId;

  final String? imgUrl;

  const SubscriptionPlanDeleteData(
      {required this.subscriptionPlanId, this.imgUrl});

  @override
  List<Object?> get props => [subscriptionPlanId, imgUrl];
}
