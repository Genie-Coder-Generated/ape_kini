import 'package:issue/domain/entities/issue_entity.dart';
import 'package:issue/view_models/issue_selection_cubit/issue_selection_cubit.dart';

extension IssueSelectionExtension on IssueSelectionCubit {
  IssueEntity? get selectedIssue {
    final state = this.state;
    return state is IssueSelected ? state.issueEntity : null;
  }
}
