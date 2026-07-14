import 'package:equatable/equatable.dart';

class DeliveryHistoryDeleteData extends Equatable {
  final String deliveryHistoryId;

  final String riderId;
  final String? imgUrl;

  const DeliveryHistoryDeleteData(
      {required this.deliveryHistoryId, required this.riderId, this.imgUrl});

  @override
  List<Object?> get props => [deliveryHistoryId, riderId, imgUrl];
}
