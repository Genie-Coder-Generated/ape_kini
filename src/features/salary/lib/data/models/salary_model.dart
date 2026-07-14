import 'package:salary/data/enums/salary_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:salary/domain/entities/salary_entity.dart';
// import 'package:salary/salary.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Salary entity from json and to json
part 'salary_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SalaryModel extends SalaryEntity {
  const SalaryModel({
    super.id,
    super.totalSalary,
    super.salaryMonth,
    super.baseSalary,
    super.bonus,
    super.deduction,
    super.createdAt,
    super.paidAt,
    super.updatedAt,
    super.salaryStatus,
  });

  factory SalaryModel.fromJson(Map<String, dynamic> json) =>
      _$SalaryModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SalaryModelToJson(this);
}
