import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';

import '../entities/salary_entity.dart';
import '../repositories/i_repositories/i_salary_repository.dart';
import 'package:salary/applications/data/models/salary_list_query.dart';

class GetAllSalaries
    implements IEitherUseCase<List<SalaryEntity>, SalaryListQuery> {
  final ISalaryRepository _iSalaryRepository;

  GetAllSalaries(this._iSalaryRepository);

  @override
  Future<Either<IFailure, List<SalaryEntity>>> call(
          SalaryListQuery params) async =>
      _iSalaryRepository.getAllSalaries(params);
}
