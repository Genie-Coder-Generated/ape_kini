import 'package:equatable/equatable.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';

class RevenueFormData extends Equatable {
  final RevenueEntity revenueEntity;

  final String shopId;
  final String branchId;

  const RevenueFormData({
    required this.revenueEntity,
    required this.shopId,
    required this.branchId,
  });

  @override
  List<Object?> get props => [
        revenueEntity,
        shopId,
        branchId,
      ];
}
