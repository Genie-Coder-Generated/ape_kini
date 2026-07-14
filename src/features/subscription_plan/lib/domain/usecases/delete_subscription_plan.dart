import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_delete_data.dart';
import 'package:subscription_plan/domain/repositories/i_repositories/i_subscription_plan_repository.dart';

class DeleteSubscriptionPlan
    implements IEitherUseCase<bool, SubscriptionPlanDeleteData> {
  final ISubscriptionPlanRepository _iSubscriptionPlanRepository;

  DeleteSubscriptionPlan(this._iSubscriptionPlanRepository);

  @override
  Future<Either<IFailure, bool>> call(
          SubscriptionPlanDeleteData params) async =>
      _iSubscriptionPlanRepository.deleteSubscriptionPlan(params);
}
