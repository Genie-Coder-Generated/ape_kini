import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';

import '../entities/user_entity.dart';
import '../repositories/i_repositories/i_user_repository.dart';
import 'package:user/applications/data/models/user_list_query.dart';

class GetAllUsers implements IEitherUseCase<List<UserEntity>, UserListQuery> {
  final IUserRepository _iUserRepository;

  GetAllUsers(this._iUserRepository);

  @override
  Future<Either<IFailure, List<UserEntity>>> call(UserListQuery params) async =>
      _iUserRepository.getAllUsers(params);
}
