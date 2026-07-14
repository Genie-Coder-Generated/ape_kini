import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:earning/applications/data/models/earning_form_data.dart';
import 'package:earning/domain/repositories/i_repositories/i_earning_repository.dart';

class SaveEarning implements IEitherUseCase<String, EarningFormData> {
  final IEarningRepository _iEarningRepository;

  SaveEarning(this._iEarningRepository);

  @override
  Future<Either<IFailure, String>> call(EarningFormData params) async =>
      _iEarningRepository.saveEarning(params);
}
