import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:system_announcement/applications/data/models/system_announcement_form_data.dart';
import 'package:system_announcement/domain/repositories/i_repositories/i_system_announcement_repository.dart';

class SaveSystemAnnouncement
    implements IEitherUseCase<String, SystemAnnouncementFormData> {
  final ISystemAnnouncementRepository _iSystemAnnouncementRepository;

  SaveSystemAnnouncement(this._iSystemAnnouncementRepository);

  @override
  Future<Either<IFailure, String>> call(
          SystemAnnouncementFormData params) async =>
      _iSystemAnnouncementRepository.saveSystemAnnouncement(params);
}
