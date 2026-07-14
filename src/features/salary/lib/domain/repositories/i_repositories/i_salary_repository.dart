import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:salary/applications/data/models/salary_form_data.dart';
import 'package:salary/applications/data/models/salary_delete_data.dart';
import 'package:salary/applications/data/models/salary_list_query.dart';
import 'package:salary/applications/data/models/salary_query.dart';

import '../../entities/salary_entity.dart';

abstract class ISalaryRepository {
  Future<Either<IFailure, String>> saveSalary(SalaryFormData salaryFormData);
  Future<Either<IFailure, bool>> updateSalary(SalaryFormData salaryFormData);
  Future<Either<IFailure, bool>> deleteSalary(
      SalaryDeleteData salaryDeleteData);
  Future<Either<IFailure, SalaryEntity>> getSalary(SalaryQuery salaryQuery);

  Future<Either<IFailure, List<SalaryEntity>>> getAllSalaries(
      SalaryListQuery salaryListQuery);
}
