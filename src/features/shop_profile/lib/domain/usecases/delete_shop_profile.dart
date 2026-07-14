import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shop_profile/applications/data/models/shop_profile_delete_data.dart';
import 'package:shop_profile/domain/repositories/i_repositories/i_shop_profile_repository.dart';

class DeleteShopProfile implements IEitherUseCase<bool, ShopProfileDeleteData> {
  final IShopProfileRepository _iShopProfileRepository;

  DeleteShopProfile(this._iShopProfileRepository);

  @override
  Future<Either<IFailure, bool>> call(ShopProfileDeleteData params) async =>
      _iShopProfileRepository.deleteShopProfile(params);
}
