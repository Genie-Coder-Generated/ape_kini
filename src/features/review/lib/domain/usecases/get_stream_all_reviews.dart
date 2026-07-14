import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:review/domain/entities/review_entity.dart';
import 'package:review/domain/repositories/i_repositories/i_review_repository.dart';
import 'package:review/applications/data/models/review_list_query.dart';

class GetStreamAllReviews
    implements IOptionStreamUseCase<List<ReviewEntity>, ReviewListQuery> {
  final IReviewRepository _iReviewRepository;

  GetStreamAllReviews(this._iReviewRepository);

  @override
  Option<Stream<List<ReviewEntity>>> call(ReviewListQuery params) =>
      _iReviewRepository.getStreamAllReviews(params);
}
