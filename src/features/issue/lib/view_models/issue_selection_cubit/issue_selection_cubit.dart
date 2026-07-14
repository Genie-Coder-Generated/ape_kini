import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:issue/domain/entities/issue_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:issue/constants/issue_router_path_const.dart';

// Issue selection state class
part 'issue_selection_state.dart';

// Start Issue Selection Cubit from here
class IssueSelectionCubit extends Cubit<IssueSelectionState>
    implements Disposable {
  IssueSelectionCubit() : super(IssueSelectInitial());

  void selectIssue({required IssueEntity issueEntity}) {
    debugPrint('SelectIssueCubit | selectIssue | ${issueEntity.toString()}');
    emit(IssueSelected(issueEntity));
  }

  void unSelectIssue() => emit(IssueUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
