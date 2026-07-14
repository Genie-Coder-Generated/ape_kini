import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';

import '../entities/subscription_plan_entity.dart';
import '../repositories/i_repositories/i_subscription_plan_repository.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_list_query.dart';

class GetAllSubscriptionPlans
    implements
        IEitherUseCase<List<SubscriptionPlanEntity>,
            SubscriptionPlanListQuery> {
  final ISubscriptionPlanRepository _iSubscriptionPlanRepository;

  GetAllSubscriptionPlans(this._iSubscriptionPlanRepository);

  @override
  Future<Either<IFailure, List<SubscriptionPlanEntity>>> call(
          SubscriptionPlanListQuery params) async =>
      _iSubscriptionPlanRepository.getAllSubscriptionPlans(params);
}
