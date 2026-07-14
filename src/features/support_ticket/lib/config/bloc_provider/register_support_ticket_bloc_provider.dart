import 'package:support_ticket/view_models/support_ticket_list_cubit/support_ticket_list_cubit.dart';
import 'package:support_ticket/view_models/support_ticket_selection_cubit/support_ticket_selection_cubit.dart';
import 'package:support_ticket/view_models/edit_support_ticket_cubit/edit_support_ticket_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:support_ticket/support_ticket.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:support_ticket/view_models/save_support_ticket_list_cubit/save_support_ticket_list_cubit.dart';



abstract final class SupportTicketBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- SupportTicket Bloc Provider ------
    BlocProvider<SupportTicketSelectionCubit>.value(
      value: sl<SupportTicketSelectionCubit>(),
    ),
    BlocProvider<EditSupportTicketCubit>(
      create: (BuildContext context) => sl<EditSupportTicketCubit>(),
    ),
    BlocProvider<SupportTicketListCubit>(
      create: (BuildContext context) => sl<SupportTicketListCubit>(),
    ),
    BlocProvider<SaveSupportTicketListCubit>(
      create: (BuildContext context) => sl<SaveSupportTicketListCubit>(),
    ),
    
  ];
}