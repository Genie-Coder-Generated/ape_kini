import 'package:issue/view_models/issue_list_cubit/issue_list_cubit.dart';
import 'package:issue/view_models/issue_selection_cubit/issue_selection_cubit.dart';
import 'package:issue/view_models/edit_issue_cubit/edit_issue_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:issue/issue.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:issue/view_models/save_issue_list_cubit/save_issue_list_cubit.dart';



abstract final class IssueBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Issue Bloc Provider ------
    BlocProvider<IssueSelectionCubit>.value(
      value: sl<IssueSelectionCubit>(),
    ),
    BlocProvider<EditIssueCubit>(
      create: (BuildContext context) => sl<EditIssueCubit>(),
    ),
    BlocProvider<IssueListCubit>(
      create: (BuildContext context) => sl<IssueListCubit>(),
    ),
    BlocProvider<SaveIssueListCubit>(
      create: (BuildContext context) => sl<SaveIssueListCubit>(),
    ),
    
  ];
}