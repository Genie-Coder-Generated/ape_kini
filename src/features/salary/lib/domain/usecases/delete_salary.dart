import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:salary/applications/data/models/salary_delete_data.dart';
import 'package:salary/domain/repositories/i_repositories/i_salary_repository.dart';

class DeleteSalary implements IEitherUseCase<bool, SalaryDeleteData> {
  final ISalaryRepository _iSalaryRepository;

  DeleteSalary(this._iSalaryRepository);

  @override
  Future<Either<IFailure, bool>> call(SalaryDeleteData params) async =>
      _iSalaryRepository.deleteSalary(params);
}
