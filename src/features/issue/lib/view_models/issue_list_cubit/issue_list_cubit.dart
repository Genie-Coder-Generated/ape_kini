import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:issue/domain/entities/issue_entity.dart';
import 'package:issue/applications/data/models/issue_list_query.dart';
import 'package:issue/issue.dart';

// ----- Issue List Cubit state ------
part 'issue_list_state.dart';

// Issue List Cubit
class IssueListCubit extends Cubit<IssueListState> {
  IssueListCubit({required this.getStreamAllIssues})
      : super(IssueListInitial());

  final GetStreamAllIssues getStreamAllIssues;

  // -------- Load Stream Issue List --------
  void loadAllIssues() {
    debugPrint('IssueCubit | loadAllIssues | ');
    getStreamAllIssues.loadStreamData(
      params: IssueListQuery(),
      onLoading: () => emit(IssueListLoading()),
      onEmpty: () => emit(IssueListEmpty()),
      onSuccess: (issueList) => emit(IssueListLoaded(issueList: issueList)),
      onFailed: (message) => emit(IssueListLoadingFailed(message: message)),
    );
  }
}
