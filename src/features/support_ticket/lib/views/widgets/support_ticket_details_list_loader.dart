import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
import 'package:support_ticket/view_models/support_ticket_list_cubit/support_ticket_list_cubit.dart';
import 'package:support_ticket/views/widgets/support_ticket_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class SupportTicketDetailsListLoader extends StatelessWidget {
  const SupportTicketDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SupportTicketListCubit, SupportTicketListState>(
        bloc: context.read<SupportTicketListCubit>()..loadAllSupportTickets(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is SupportTicketListLoaded) {
            final List<SupportTicketEntity> supportTickets =
                state.supportTicketList;
            debugPrint(
                'SupportTicketList | supportTickets length: ${supportTickets.length}');

            return SupportTicketDetailsListBuilder(
                supportTickets: supportTickets);
          } else if (state is SupportTicketListLoading) {
            return const BuildLoading();
          } else if (state is SupportTicketListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(
                title: 'No SupportTicket Available.');
          }
        });
  }
}
