import 'package:equatable/equatable.dart';

class SalaryListQuery extends Equatable {
  final String? shopId;
  final String? staffId;

  const SalaryListQuery({
    this.shopId,
    this.staffId,
  });

  @override
  List<Object?> get props => [
        shopId,
        staffId,
      ];
}
