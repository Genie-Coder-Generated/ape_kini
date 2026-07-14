part of 'admin_selection_cubit.dart';

abstract class AdminSelectionState extends Equatable {
  const AdminSelectionState();
}

class AdminSelectInitial extends AdminSelectionState {
  @override
  List<Object> get props => [];
}

class AdminSelected extends AdminSelectionState {
  final AdminEntity adminEntity;

  const AdminSelected(this.adminEntity);

  @override
  List<Object> get props => [adminEntity];
}

class AdminUnSelect extends AdminSelectionState {
  @override
  List<Object> get props => [];
}
