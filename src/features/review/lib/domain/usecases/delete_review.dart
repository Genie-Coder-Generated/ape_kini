import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:review/applications/data/models/review_delete_data.dart';
import 'package:review/domain/repositories/i_repositories/i_review_repository.dart';

class DeleteReview implements IEitherUseCase<bool, ReviewDeleteData> {
  final IReviewRepository _iReviewRepository;

  DeleteReview(this._iReviewRepository);

  @override
  Future<Either<IFailure, bool>> call(ReviewDeleteData params) async =>
      _iReviewRepository.deleteReview(params);
}
