import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:system_announcement/applications/data/models/system_announcement_delete_data.dart';
import 'package:system_announcement/domain/repositories/i_repositories/i_system_announcement_repository.dart';

class DeleteSystemAnnouncement
    implements IEitherUseCase<bool, SystemAnnouncementDeleteData> {
  final ISystemAnnouncementRepository _iSystemAnnouncementRepository;

  DeleteSystemAnnouncement(this._iSystemAnnouncementRepository);

  @override
  Future<Either<IFailure, bool>> call(
          SystemAnnouncementDeleteData params) async =>
      _iSystemAnnouncementRepository.deleteSystemAnnouncement(params);
}
