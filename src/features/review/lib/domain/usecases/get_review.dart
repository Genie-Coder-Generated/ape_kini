import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:review/domain/entities/review_entity.dart';
import 'package:review/domain/repositories/i_repositories/i_review_repository.dart';
import 'package:review/applications/data/models/review_query.dart';

class GetReview implements IEitherUseCase<ReviewEntity, ReviewQuery> {
  final IReviewRepository _iReviewRepository;

  GetReview(this._iReviewRepository);

  @override
  Future<Either<IFailure, ReviewEntity>> call(ReviewQuery params) async =>
      _iReviewRepository.getReview(params);
}
