import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:system_announcement/applications/data/models/system_announcement_form_data.dart';
import 'package:system_announcement/domain/repositories/i_repositories/i_system_announcement_repository.dart';

class UpdateSystemAnnouncement
    implements IEitherUseCase<bool, SystemAnnouncementFormData> {
  final ISystemAnnouncementRepository _iSystemAnnouncementRepository;

  UpdateSystemAnnouncement(this._iSystemAnnouncementRepository);

  @override
  Future<Either<IFailure, bool>> call(
          SystemAnnouncementFormData params) async =>
      _iSystemAnnouncementRepository.updateSystemAnnouncement(params);
}
