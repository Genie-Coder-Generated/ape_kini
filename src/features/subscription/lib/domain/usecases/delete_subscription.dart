import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:subscription/applications/data/models/subscription_delete_data.dart';
import 'package:subscription/domain/repositories/i_repositories/i_subscription_repository.dart';

class DeleteSubscription
    implements IEitherUseCase<bool, SubscriptionDeleteData> {
  final ISubscriptionRepository _iSubscriptionRepository;

  DeleteSubscription(this._iSubscriptionRepository);

  @override
  Future<Either<IFailure, bool>> call(SubscriptionDeleteData params) async =>
      _iSubscriptionRepository.deleteSubscription(params);
}
