import 'package:equatable/equatable.dart';
import 'package:salary/domain/entities/salary_entity.dart';

class SalaryFormData extends Equatable {
  final SalaryEntity salaryEntity;

  final String shopId;
  final String staffId;

  const SalaryFormData({
    required this.salaryEntity,
    required this.shopId,
    required this.staffId,
  });

  @override
  List<Object?> get props => [
        salaryEntity,
        shopId,
        staffId,
      ];
}
