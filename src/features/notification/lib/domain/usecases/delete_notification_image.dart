import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:notification/domain/repositories/i_repositories/i_notification_image_repository.dart';

class DeleteNotificationImage extends IEitherUseCase<bool, String> {
  final INotificationImageRepository _iNotificationImageRepository;

  DeleteNotificationImage(this._iNotificationImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iNotificationImageRepository.deleteNotificationImage(params);
}
