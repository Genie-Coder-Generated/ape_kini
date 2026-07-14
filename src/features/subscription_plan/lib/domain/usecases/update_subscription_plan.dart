import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_form_data.dart';
import 'package:subscription_plan/domain/repositories/i_repositories/i_subscription_plan_repository.dart';

class UpdateSubscriptionPlan
    implements IEitherUseCase<bool, SubscriptionPlanFormData> {
  final ISubscriptionPlanRepository _iSubscriptionPlanRepository;

  UpdateSubscriptionPlan(this._iSubscriptionPlanRepository);

  @override
  Future<Either<IFailure, bool>> call(SubscriptionPlanFormData params) async =>
      _iSubscriptionPlanRepository.updateSubscriptionPlan(params);
}
