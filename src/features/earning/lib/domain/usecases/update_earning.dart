import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:earning/applications/data/models/earning_form_data.dart';
import 'package:earning/domain/repositories/i_repositories/i_earning_repository.dart';

class UpdateEarning implements IEitherUseCase<bool, EarningFormData> {
  final IEarningRepository _iEarningRepository;

  UpdateEarning(this._iEarningRepository);

  @override
  Future<Either<IFailure, bool>> call(EarningFormData params) async =>
      _iEarningRepository.updateEarning(params);
}
