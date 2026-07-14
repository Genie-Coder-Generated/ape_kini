import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
import 'package:system_announcement/domain/repositories/i_repositories/i_system_announcement_repository.dart';
import 'package:system_announcement/applications/data/models/system_announcement_list_query.dart';

class GetStreamAllSystemAnnouncements
    implements
        IOptionStreamUseCase<List<SystemAnnouncementEntity>,
            SystemAnnouncementListQuery> {
  final ISystemAnnouncementRepository _iSystemAnnouncementRepository;

  GetStreamAllSystemAnnouncements(this._iSystemAnnouncementRepository);

  @override
  Option<Stream<List<SystemAnnouncementEntity>>> call(
          SystemAnnouncementListQuery params) =>
      _iSystemAnnouncementRepository.getStreamAllSystemAnnouncements(params);
}
