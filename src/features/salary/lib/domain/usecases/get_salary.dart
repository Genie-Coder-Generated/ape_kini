import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:salary/domain/entities/salary_entity.dart';
import 'package:salary/domain/repositories/i_repositories/i_salary_repository.dart';
import 'package:salary/applications/data/models/salary_query.dart';

class GetSalary implements IEitherUseCase<SalaryEntity, SalaryQuery> {
  final ISalaryRepository _iSalaryRepository;

  GetSalary(this._iSalaryRepository);

  @override
  Future<Either<IFailure, SalaryEntity>> call(SalaryQuery params) async =>
      _iSalaryRepository.getSalary(params);
}
