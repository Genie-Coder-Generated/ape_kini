import 'package:message/view_models/message_list_cubit/message_list_cubit.dart';
import 'package:message/view_models/message_selection_cubit/message_selection_cubit.dart';
import 'package:message/view_models/edit_message_cubit/edit_message_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:message/message.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:message/view_models/save_message_list_cubit/save_message_list_cubit.dart';



abstract final class MessageBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Message Bloc Provider ------
    BlocProvider<MessageSelectionCubit>.value(
      value: sl<MessageSelectionCubit>(),
    ),
    BlocProvider<EditMessageCubit>(
      create: (BuildContext context) => sl<EditMessageCubit>(),
    ),
    BlocProvider<MessageListCubit>(
      create: (BuildContext context) => sl<MessageListCubit>(),
    ),
    BlocProvider<SaveMessageListCubit>(
      create: (BuildContext context) => sl<SaveMessageListCubit>(),
    ),
    
  ];
}