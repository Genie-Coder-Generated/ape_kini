import 'package:equatable/equatable.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';

class DeliveryHistoryFormData extends Equatable {
  final DeliveryHistoryEntity deliveryHistoryEntity;

  final String riderId;

  const DeliveryHistoryFormData({
    required this.deliveryHistoryEntity,
    required this.riderId,
  });

  @override
  List<Object?> get props => [
        deliveryHistoryEntity,
        riderId,
      ];
}
