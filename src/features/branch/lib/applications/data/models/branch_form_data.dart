import 'package:equatable/equatable.dart';
import 'package:branch/domain/entities/branch_entity.dart';

class BranchFormData extends Equatable {
  final BranchEntity branchEntity;

  final String shopId;

  const BranchFormData({
    required this.branchEntity,
    required this.shopId,
  });

  @override
  List<Object?> get props => [
        branchEntity,
        shopId,
      ];
}
