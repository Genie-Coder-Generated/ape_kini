import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:due/domain/repositories/i_repositories/i_due_image_repository.dart';

class DeleteDueImage extends IEitherUseCase<bool, String> {
  final IDueImageRepository _iDueImageRepository;

  DeleteDueImage(this._iDueImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iDueImageRepository.deleteDueImage(params);
}
