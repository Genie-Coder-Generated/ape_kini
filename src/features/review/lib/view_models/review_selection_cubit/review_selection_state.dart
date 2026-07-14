part of 'review_selection_cubit.dart';

abstract class ReviewSelectionState extends Equatable {
  const ReviewSelectionState();
}

class ReviewSelectInitial extends ReviewSelectionState {
  @override
  List<Object> get props => [];
}

class ReviewSelected extends ReviewSelectionState {
  final ReviewEntity reviewEntity;

  const ReviewSelected(this.reviewEntity);

  @override
  List<Object> get props => [reviewEntity];
}

class ReviewUnSelect extends ReviewSelectionState {
  @override
  List<Object> get props => [];
}
