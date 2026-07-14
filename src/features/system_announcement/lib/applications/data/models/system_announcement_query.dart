import 'package:equatable/equatable.dart';

class SystemAnnouncementQuery extends Equatable {
  final String? systemAnnouncementId;

  const SystemAnnouncementQuery({
    this.systemAnnouncementId,
  });

  @override
  List<Object?> get props => [
        systemAnnouncementId,
      ];
}
