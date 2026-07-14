import 'package:salary/data/models/salary_model.dart';
import 'package:salary/domain/entities/salary_entity.dart';

abstract class ISalaryServiceFireStoreDataSource {
  Future<String?> saveSalary({
    required SalaryModel salary,
    required String shopId,
    required String staffId,
  });

  Future<bool> updateSalary({
    required SalaryModel salary,
    required String shopId,
    required String staffId,
  });

  Future<bool> deleteSalary({
    required String salaryId,
    required String shopId,
    required String staffId,
  });

  Future<SalaryEntity?> getSalary({
    required String salaryId,
    required String shopId,
    required String staffId,
  });

  Future<List<SalaryEntity>?> getAllSalaries({
    required String shopId,
    required String staffId,
  });
}
