import 'package:equatable/equatable.dart';

class SalaryQuery extends Equatable {
  final String? salaryId;

  final String? shopId;
  final String? staffId;

  const SalaryQuery({
    this.salaryId,
    this.shopId,
    this.staffId,
  });

  @override
  List<Object?> get props => [
        salaryId,
        shopId,
        staffId,
      ];
}
