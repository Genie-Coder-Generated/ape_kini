import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:notification/applications/data/models/notification_image_data.dart';

import '../repositories/i_repositories/i_notification_image_repository.dart';

class UploadNotificationImage
    extends IEitherUseCase<String, NotificationImageData> {
  final INotificationImageRepository _iNotificationImageRepository;

  UploadNotificationImage(this._iNotificationImageRepository);

  @override
  Future<Either<IFailure, String>> call(NotificationImageData params) async =>
      _iNotificationImageRepository.uploadNotificationImage(params);
}
