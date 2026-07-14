import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:review/domain/repositories/i_repositories/i_review_image_repository.dart';

class DeleteReviewImage extends IEitherUseCase<bool, String> {
  final IReviewImageRepository _iReviewImageRepository;

  DeleteReviewImage(this._iReviewImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iReviewImageRepository.deleteReviewImage(params);
}
