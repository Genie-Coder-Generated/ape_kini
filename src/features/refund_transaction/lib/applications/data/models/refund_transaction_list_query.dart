import 'package:equatable/equatable.dart';

class RefundTransactionListQuery extends Equatable {
  final String? shopId;
  final String? branchId;

  const RefundTransactionListQuery({
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        shopId,
        branchId,
      ];
}
