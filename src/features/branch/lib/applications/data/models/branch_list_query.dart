import 'package:equatable/equatable.dart';

class BranchListQuery extends Equatable {
  final String? shopId;

  const BranchListQuery({
    this.shopId,
  });

  @override
  List<Object?> get props => [
        shopId,
      ];
}
