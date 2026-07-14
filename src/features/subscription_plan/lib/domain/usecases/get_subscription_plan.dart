import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';
import 'package:subscription_plan/domain/repositories/i_repositories/i_subscription_plan_repository.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_query.dart';

class GetSubscriptionPlan
    implements IEitherUseCase<SubscriptionPlanEntity, SubscriptionPlanQuery> {
  final ISubscriptionPlanRepository _iSubscriptionPlanRepository;

  GetSubscriptionPlan(this._iSubscriptionPlanRepository);

  @override
  Future<Either<IFailure, SubscriptionPlanEntity>> call(
          SubscriptionPlanQuery params) async =>
      _iSubscriptionPlanRepository.getSubscriptionPlan(params);
}
