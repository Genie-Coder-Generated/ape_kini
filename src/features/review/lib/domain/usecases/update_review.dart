import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:review/applications/data/models/review_form_data.dart';
import 'package:review/domain/repositories/i_repositories/i_review_repository.dart';

class UpdateReview implements IEitherUseCase<bool, ReviewFormData> {
  final IReviewRepository _iReviewRepository;

  UpdateReview(this._iReviewRepository);

  @override
  Future<Either<IFailure, bool>> call(ReviewFormData params) async =>
      _iReviewRepository.updateReview(params);
}
