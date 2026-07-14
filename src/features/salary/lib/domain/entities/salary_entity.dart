import 'package:salary/data/enums/salary_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:salary/salary.dart';

// Auto generate Salary entity from json and to json
part 'salary_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SalaryEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  @JsonKey(defaultValue: 0)
  final double? totalSalary;

  final String? salaryMonth;

  @JsonKey(defaultValue: 0)
  final double? baseSalary;

  @JsonKey(defaultValue: 0)
  final double? bonus;

  @JsonKey(defaultValue: 0)
  final double? deduction;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? paidAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final SalaryStatus? salaryStatus;

  const SalaryEntity({
    this.id,
    this.totalSalary,
    this.salaryMonth,
    this.baseSalary,
    this.bonus,
    this.deduction,
    this.createdAt,
    this.paidAt,
    this.updatedAt,
    this.salaryStatus,
  });

  SalaryEntity copyWith({
    String? id,
    double? totalSalary,
    String? salaryMonth,
    double? baseSalary,
    double? bonus,
    double? deduction,
    DateTime? createdAt,
    DateTime? paidAt,
    DateTime? updatedAt,
    SalaryStatus? salaryStatus,
  }) {
    return SalaryEntity(
      id: id ?? this.id,
      totalSalary: totalSalary ?? this.totalSalary,
      salaryMonth: salaryMonth ?? this.salaryMonth,
      baseSalary: baseSalary ?? this.baseSalary,
      bonus: bonus ?? this.bonus,
      deduction: deduction ?? this.deduction,
      createdAt: createdAt ?? this.createdAt,
      paidAt: paidAt ?? this.paidAt,
      updatedAt: updatedAt ?? this.updatedAt,
      salaryStatus: salaryStatus ?? this.salaryStatus,
    );
  }

  factory SalaryEntity.fromJson(Map<String, dynamic> json) =>
      _$SalaryEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SalaryEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        totalSalary,
        salaryMonth,
        baseSalary,
        bonus,
        deduction,
        createdAt,
        paidAt,
        updatedAt,
        salaryStatus,
      ];
}
