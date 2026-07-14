import 'package:equatable/equatable.dart';

class RevenueQuery extends Equatable {
  final String? revenueId;

  final String? shopId;
  final String? branchId;

  const RevenueQuery({
    this.revenueId,
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        revenueId,
        shopId,
        branchId,
      ];
}
