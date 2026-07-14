import 'package:chat/view_models/chat_list_cubit/chat_list_cubit.dart';
import 'package:chat/view_models/chat_selection_cubit/chat_selection_cubit.dart';
import 'package:chat/view_models/edit_chat_cubit/edit_chat_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat/chat.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:chat/view_models/save_chat_list_cubit/save_chat_list_cubit.dart';


import 'package:chat/view_models/chat_search_cubit/chat_search_cubit.dart';


abstract final class ChatBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Chat Bloc Provider ------
    BlocProvider<ChatSelectionCubit>.value(
      value: sl<ChatSelectionCubit>(),
    ),
    BlocProvider<EditChatCubit>(
      create: (BuildContext context) => sl<EditChatCubit>(),
    ),
    BlocProvider<ChatListCubit>(
      create: (BuildContext context) => sl<ChatListCubit>(),
    ),
    BlocProvider<SaveChatListCubit>(
      create: (BuildContext context) => sl<SaveChatListCubit>(),
    ),
    
    BlocProvider<ChatSearchCubit>(
      create: (BuildContext context) => sl<ChatSearchCubit>(),
    ),
    
  ];
}