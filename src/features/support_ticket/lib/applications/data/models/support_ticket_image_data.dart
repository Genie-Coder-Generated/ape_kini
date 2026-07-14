import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';

class SupportTicketImageData extends Equatable {
  final String? supportTicketId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const SupportTicketImageData({
    this.supportTicketId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props => [supportTicketId, pickedFile, onProgress];
}
