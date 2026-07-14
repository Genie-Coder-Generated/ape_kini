import 'package:equatable/equatable.dart';

class CashListQuery extends Equatable {
  final String? shopId;
  final String? branchId;

  const CashListQuery({
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        shopId,
        branchId,
      ];
}
