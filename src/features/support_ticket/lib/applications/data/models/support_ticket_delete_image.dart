import 'package:equatable/equatable.dart';

class SupportTicketDeleteImage extends Equatable {
  final String? supportTicketId;

  final String? imgUrl;

  const SupportTicketDeleteImage({this.supportTicketId, this.imgUrl});

  @override
  List<Object?> get props => [supportTicketId, imgUrl];
}
