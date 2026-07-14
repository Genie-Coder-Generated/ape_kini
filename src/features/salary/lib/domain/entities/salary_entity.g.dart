// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'salary_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalaryEntity _$SalaryEntityFromJson(
  Map<String, dynamic> json,
) =>
    SalaryEntity(
      id: json['id'] as String?,
      totalSalary: json['totalSalary'] as double?,
      salaryMonth: json['salaryMonth'] as String?,
      baseSalary: json['baseSalary'] as double?,
      bonus: json['bonus'] as double?,
      deduction: json['deduction'] as double?,
      createdAt: json['createdAt'] as DateTime?,
      paidAt: json['paidAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      salaryStatus: json['salaryStatus'] as SalaryStatus?,
    );

Map<String, dynamic> _$SalaryEntityToJson(
  SalaryEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('totalSalary', instance.totalSalary);

  writeNotNull('salaryMonth', instance.salaryMonth);

  writeNotNull('baseSalary', instance.baseSalary);

  writeNotNull('bonus', instance.bonus);

  writeNotNull('deduction', instance.deduction);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('paidAt', instance.paidAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('salaryStatus', instance.salaryStatus);

  return val;
}
