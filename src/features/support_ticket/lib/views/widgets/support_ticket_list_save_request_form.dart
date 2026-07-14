import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:support_ticket/assets/mock_data/fake_support_ticket_data.dart';
import 'package:support_ticket/view_models/save_support_ticket_list_cubit/save_support_ticket_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class SupportTicketListSaveRequestForm extends StatelessWidget {
  const SupportTicketListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveSupportTicketListCubit>()
            .saveSupportTickets(supportTickets: fakeSupportTickets),
      ),
    );
  }
}
