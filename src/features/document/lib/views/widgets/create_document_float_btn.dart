import 'package:flutter/material.dart';
import 'package:document/views/screens/document_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:document/view_models/edit_document_cubit/edit_document_cubit.dart';

class CreateDocumentFloatBtn extends StatelessWidget {
  const CreateDocumentFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createDocumentHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const DocumentEditScreen(),
        onWillPop: () => context.read<EditDocumentCubit>().clear(),
      ).show(),
    );
  }
}
