import 'package:flutter/material.dart';
import 'package:support_ticket/views/screens/support_ticket_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:support_ticket/view_models/edit_support_ticket_cubit/edit_support_ticket_cubit.dart';

class CreateSupportTicketFloatBtn extends StatelessWidget {
  const CreateSupportTicketFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createSupportTicketHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const SupportTicketEditScreen(),
        onWillPop: () => context.read<EditSupportTicketCubit>().clear(),
      ).show(),
    );
  }
}
