import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:issue/issue.dart';
import 'package:issue/applications/managers/issue_data_manager.dart';
import 'package:issue/domain/entities/issue_entity.dart';
import 'package:issue/applications/data/models/issue_form_data.dart';

// Issue save list item state
part 'save_issue_list_state.dart';

// Start Issue Save List Item Cubit from here
class SaveIssueListCubit extends Cubit<SaveIssueListState> {
  SaveIssueListCubit({
    required this.issueDataManager,
  }) : super(SaveIssueListInitial());

  final IssueDataManager issueDataManager;

  Future<void> saveIssues({required List<IssueEntity> issues}) async {
    emit(IssueListSaving());

    for (var issueEntity in issues) {
      emit(IssueSaving());

      final IssueFormData issueFormData = IssueFormData(
        issueEntity: issueEntity,
      );

      issueDataManager.saveIssueInfo(issueFormData: issueFormData);
    }

    emit(IssueListSaved());
  }
}
