import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';

import '../entities/subscription_entity.dart';
import '../repositories/i_repositories/i_subscription_repository.dart';
import 'package:subscription/applications/data/models/subscription_list_query.dart';

class GetAllSubscriptions
    implements IEitherUseCase<List<SubscriptionEntity>, SubscriptionListQuery> {
  final ISubscriptionRepository _iSubscriptionRepository;

  GetAllSubscriptions(this._iSubscriptionRepository);

  @override
  Future<Either<IFailure, List<SubscriptionEntity>>> call(
          SubscriptionListQuery params) async =>
      _iSubscriptionRepository.getAllSubscriptions(params);
}
