import 'package:salary/applications/data/models/salary_delete_data.dart';
import 'package:salary/applications/data/models/salary_form_data.dart';
import 'package:salary/constants/salary_txt_const.dart';
import 'package:salary/domain/usecases/delete_salary.dart';
import 'package:salary/domain/usecases/save_salary.dart';
import 'package:salary/domain/usecases/update_salary.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class SalaryDataManager {
  final SaveSalary saveSalary;
  final UpdateSalary updateSalary;
  final DeleteSalary deleteSalary;

  SalaryDataManager({
    required this.saveSalary,
    required this.updateSalary,
    required this.deleteSalary,
  });

  Future<String?> saveSalaryInfo({
    required SalaryFormData salaryFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveSalary(
      salaryFormData,
    );

    return eitherResponse.handleReport(
      successMsg: SalaryTxtConst.salarySavedSuccessfully,
    );
  }

  Future<void> updateSalaryInfo({
    required SalaryFormData salaryFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateSalary(
      salaryFormData,
    );

    eitherResponse.handleReport(
      successMsg: SalaryTxtConst.salaryUpdatedSuccessfully,
    );
  }

  Future<void> deleteSalaryInfo({
    required SalaryDeleteData salaryDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteSalary(
      salaryDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: SalaryTxtConst.salaryDeletedSuccessfully,
    );
  }
}
