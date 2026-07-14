import 'package:document/view_models/document_list_cubit/document_list_cubit.dart';
import 'package:document/view_models/document_selection_cubit/document_selection_cubit.dart';
import 'package:document/view_models/edit_document_cubit/edit_document_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:document/document.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:document/view_models/save_document_list_cubit/save_document_list_cubit.dart';



abstract final class DocumentBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Document Bloc Provider ------
    BlocProvider<DocumentSelectionCubit>.value(
      value: sl<DocumentSelectionCubit>(),
    ),
    BlocProvider<EditDocumentCubit>(
      create: (BuildContext context) => sl<EditDocumentCubit>(),
    ),
    BlocProvider<DocumentListCubit>(
      create: (BuildContext context) => sl<DocumentListCubit>(),
    ),
    BlocProvider<SaveDocumentListCubit>(
      create: (BuildContext context) => sl<SaveDocumentListCubit>(),
    ),
    
  ];
}