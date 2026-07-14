import 'package:equatable/equatable.dart';

class DeliveryHistoryQuery extends Equatable {
  final String? deliveryHistoryId;

  final String? riderId;

  const DeliveryHistoryQuery({
    this.deliveryHistoryId,
    this.riderId,
  });

  @override
  List<Object?> get props => [
        deliveryHistoryId,
        riderId,
      ];
}
