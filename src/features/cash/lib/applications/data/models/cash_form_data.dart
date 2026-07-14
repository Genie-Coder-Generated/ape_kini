import 'package:equatable/equatable.dart';
import 'package:cash/domain/entities/cash_entity.dart';

class CashFormData extends Equatable {
  final CashEntity cashEntity;

  final String shopId;
  final String branchId;

  const CashFormData({
    required this.cashEntity,
    required this.shopId,
    required this.branchId,
  });

  @override
  List<Object?> get props => [
        cashEntity,
        shopId,
        branchId,
      ];
}
