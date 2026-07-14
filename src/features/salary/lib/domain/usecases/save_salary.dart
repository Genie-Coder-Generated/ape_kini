import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:salary/applications/data/models/salary_form_data.dart';
import 'package:salary/domain/repositories/i_repositories/i_salary_repository.dart';

class SaveSalary implements IEitherUseCase<String, SalaryFormData> {
  final ISalaryRepository _iSalaryRepository;

  SaveSalary(this._iSalaryRepository);

  @override
  Future<Either<IFailure, String>> call(SalaryFormData params) async =>
      _iSalaryRepository.saveSalary(params);
}
