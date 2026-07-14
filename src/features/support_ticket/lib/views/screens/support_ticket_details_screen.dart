import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:support_ticket/views/widgets/create_support_ticket_float_btn.dart';

import 'package:support_ticket/views/widgets/support_ticket_details_app_bar.dart';

import 'package:support_ticket/views/widgets/build_support_ticket_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:support_ticket/view_models/support_ticket_selection_cubit/support_ticket_selection_cubit.dart';

class SupportTicketDetailsScreen extends StatelessWidget {
  const SupportTicketDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<SupportTicketSelectionCubit>().unSelectSupportTicket(),
      child: Scaffold(
        appBar: const SupportTicketDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildSupportTicketDetails(),
        ),
        floatingActionButton: const CreateSupportTicketFloatBtn(),
      ),
    );
  }
}
