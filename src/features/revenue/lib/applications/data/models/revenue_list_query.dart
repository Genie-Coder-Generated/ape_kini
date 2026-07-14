import 'package:equatable/equatable.dart';

class RevenueListQuery extends Equatable {
  final String? shopId;
  final String? branchId;

  const RevenueListQuery({
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        shopId,
        branchId,
      ];
}
