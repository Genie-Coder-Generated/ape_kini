import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:subscription/applications/data/models/subscription_form_data.dart';
import 'package:subscription/domain/repositories/i_repositories/i_subscription_repository.dart';

class SaveSubscription implements IEitherUseCase<String, SubscriptionFormData> {
  final ISubscriptionRepository _iSubscriptionRepository;

  SaveSubscription(this._iSubscriptionRepository);

  @override
  Future<Either<IFailure, String>> call(SubscriptionFormData params) async =>
      _iSubscriptionRepository.saveSubscription(params);
}
