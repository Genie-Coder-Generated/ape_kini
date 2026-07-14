import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';
import 'package:subscription/domain/repositories/i_repositories/i_subscription_repository.dart';
import 'package:subscription/applications/data/models/subscription_query.dart';

class GetSubscription
    implements IEitherUseCase<SubscriptionEntity, SubscriptionQuery> {
  final ISubscriptionRepository _iSubscriptionRepository;

  GetSubscription(this._iSubscriptionRepository);

  @override
  Future<Either<IFailure, SubscriptionEntity>> call(
          SubscriptionQuery params) async =>
      _iSubscriptionRepository.getSubscription(params);
}
