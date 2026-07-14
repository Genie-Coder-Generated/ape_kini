import 'package:equatable/equatable.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';

import 'package:cross_file/cross_file.dart';

class SupportTicketFormData extends Equatable {
  final SupportTicketEntity supportTicketEntity;

  final XFile? pickedFile;

  const SupportTicketFormData({
    required this.supportTicketEntity,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [supportTicketEntity, pickedFile];
}
