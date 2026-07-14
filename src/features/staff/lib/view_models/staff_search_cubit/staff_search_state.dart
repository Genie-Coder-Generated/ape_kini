part of 'staff_search_cubit.dart';

abstract class StaffSearchState extends Equatable {
  const StaffSearchState();
}

class StaffSearchInitial extends StaffSearchState {
  @override
  List<Object> get props => [];
}

class StaffSearchListLoaded extends StaffSearchState {
  final List<StaffEntity> staffSearchList;

  const StaffSearchListLoaded({required this.staffSearchList});

  @override
  List<Object> get props => [staffSearchList];
}
