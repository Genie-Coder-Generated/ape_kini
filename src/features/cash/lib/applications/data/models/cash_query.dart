import 'package:equatable/equatable.dart';

class CashQuery extends Equatable {
  final String? cashId;

  final String? shopId;
  final String? branchId;

  const CashQuery({
    this.cashId,
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        cashId,
        shopId,
        branchId,
      ];
}
