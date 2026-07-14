import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:earning/applications/data/models/earning_delete_data.dart';
import 'package:earning/domain/repositories/i_repositories/i_earning_repository.dart';

class DeleteEarning implements IEitherUseCase<bool, EarningDeleteData> {
  final IEarningRepository _iEarningRepository;

  DeleteEarning(this._iEarningRepository);

  @override
  Future<Either<IFailure, bool>> call(EarningDeleteData params) async =>
      _iEarningRepository.deleteEarning(params);
}
