import 'package:equatable/equatable.dart';

class SupportTicketDeleteData extends Equatable {
  final String supportTicketId;

  final String? imgUrl;

  const SupportTicketDeleteData({required this.supportTicketId, this.imgUrl});

  @override
  List<Object?> get props => [supportTicketId, imgUrl];
}
