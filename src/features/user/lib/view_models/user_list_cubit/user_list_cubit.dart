import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:user/domain/entities/user_entity.dart';
import 'package:user/applications/data/models/user_list_query.dart';
import 'package:user/user.dart';

// ----- User List Cubit state ------
part 'user_list_state.dart';

// User List Cubit
class UserListCubit extends Cubit<UserListState> {
  UserListCubit({required this.getAllUsers}) : super(UserListInitial());

  final GetAllUsers getAllUsers;

  // One Time Load User List
  Future<void> loadAllUsers() async {
    debugPrint('UserCubit | loadAllUsers | ');
    getAllUsers.loadFutureData(
      params: UserListQuery(),
      onLoading: () => emit(UserListLoading()),
      onEmpty: () => emit(UserListEmpty()),
      onSuccess: (userList) => emit(UserListLoaded(userList: userList)),
      onFailed: (message) => emit(UserListLoadingFailed(message: message)),
    );
  }
}
