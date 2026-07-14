import 'package:review/domain/entities/review_entity.dart';
import 'package:review/view_models/review_selection_cubit/review_selection_cubit.dart';

extension ReviewSelectionExtension on ReviewSelectionCubit {
  ReviewEntity? get selectedReview {
    final state = this.state;
    return state is ReviewSelected ? state.reviewEntity : null;
  }
}
