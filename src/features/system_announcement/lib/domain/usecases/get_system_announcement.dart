import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
import 'package:system_announcement/domain/repositories/i_repositories/i_system_announcement_repository.dart';
import 'package:system_announcement/applications/data/models/system_announcement_query.dart';

class GetSystemAnnouncement
    implements
        IEitherUseCase<SystemAnnouncementEntity, SystemAnnouncementQuery> {
  final ISystemAnnouncementRepository _iSystemAnnouncementRepository;

  GetSystemAnnouncement(this._iSystemAnnouncementRepository);

  @override
  Future<Either<IFailure, SystemAnnouncementEntity>> call(
          SystemAnnouncementQuery params) async =>
      _iSystemAnnouncementRepository.getSystemAnnouncement(params);
}
