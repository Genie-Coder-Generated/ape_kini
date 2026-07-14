import 'package:equatable/equatable.dart';

class SupportTicketQuery extends Equatable {
  final String? supportTicketId;

  const SupportTicketQuery({
    this.supportTicketId,
  });

  @override
  List<Object?> get props => [
        supportTicketId,
      ];
}
