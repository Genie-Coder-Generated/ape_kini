import 'package:equatable/equatable.dart';

class SystemAnnouncementDeleteData extends Equatable {
  final String systemAnnouncementId;

  final String? imgUrl;

  const SystemAnnouncementDeleteData(
      {required this.systemAnnouncementId, this.imgUrl});

  @override
  List<Object?> get props => [systemAnnouncementId, imgUrl];
}
