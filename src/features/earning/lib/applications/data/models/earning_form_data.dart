import 'package:equatable/equatable.dart';
import 'package:earning/domain/entities/earning_entity.dart';

class EarningFormData extends Equatable {
  final EarningEntity earningEntity;

  final String riderId;

  const EarningFormData({
    required this.earningEntity,
    required this.riderId,
  });

  @override
  List<Object?> get props => [
        earningEntity,
        riderId,
      ];
}
