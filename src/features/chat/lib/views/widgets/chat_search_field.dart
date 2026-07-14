import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat/view_models/chat_search_cubit/chat_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class ChatSearchField extends StatelessWidget {
  const ChatSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) =>
            context.read<ChatSearchCubit>().filterChats(txt),
        onTapSuffixIcon: () => context.read<ChatSearchCubit>().filterChats(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
