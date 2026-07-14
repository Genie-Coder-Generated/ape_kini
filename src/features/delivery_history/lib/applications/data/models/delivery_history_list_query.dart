import 'package:equatable/equatable.dart';

class DeliveryHistoryListQuery extends Equatable {
  final String? riderId;

  const DeliveryHistoryListQuery({
    this.riderId,
  });

  @override
  List<Object?> get props => [
        riderId,
      ];
}
