import 'package:equatable/equatable.dart';

class BranchQuery extends Equatable {
  final String? branchId;

  final String? shopId;

  const BranchQuery({
    this.branchId,
    this.shopId,
  });

  @override
  List<Object?> get props => [
        branchId,
        shopId,
      ];
}
