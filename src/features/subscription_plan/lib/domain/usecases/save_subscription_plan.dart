import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_form_data.dart';
import 'package:subscription_plan/domain/repositories/i_repositories/i_subscription_plan_repository.dart';

class SaveSubscriptionPlan
    implements IEitherUseCase<String, SubscriptionPlanFormData> {
  final ISubscriptionPlanRepository _iSubscriptionPlanRepository;

  SaveSubscriptionPlan(this._iSubscriptionPlanRepository);

  @override
  Future<Either<IFailure, String>> call(
          SubscriptionPlanFormData params) async =>
      _iSubscriptionPlanRepository.saveSubscriptionPlan(params);
}
