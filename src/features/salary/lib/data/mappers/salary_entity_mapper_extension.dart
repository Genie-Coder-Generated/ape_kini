import 'package:salary/data/models/salary_model.dart';
import 'package:salary/domain/entities/salary_entity.dart';

extension SalaryModelToEntity on SalaryModel {
  SalaryEntity toEntity() {
    return SalaryEntity(
        id: id,
        totalSalary: totalSalary,
        salaryMonth: salaryMonth,
        baseSalary: baseSalary,
        bonus: bonus,
        deduction: deduction,
        createdAt: createdAt,
        paidAt: paidAt,
        updatedAt: updatedAt,
        salaryStatus: salaryStatus);
  }
}

extension SalaryEntityToModel on SalaryEntity {
  SalaryModel toModel() {
    return SalaryModel(
        id: id,
        totalSalary: totalSalary,
        salaryMonth: salaryMonth,
        baseSalary: baseSalary,
        bonus: bonus,
        deduction: deduction,
        createdAt: createdAt,
        paidAt: paidAt,
        updatedAt: updatedAt,
        salaryStatus: salaryStatus);
  }
}
