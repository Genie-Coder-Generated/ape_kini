import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shop/applications/data/models/shop_delete_data.dart';
import 'package:shop/domain/repositories/i_repositories/i_shop_repository.dart';

class DeleteShop implements IEitherUseCase<bool, ShopDeleteData> {
  final IShopRepository _iShopRepository;

  DeleteShop(this._iShopRepository);

  @override
  Future<Either<IFailure, bool>> call(ShopDeleteData params) async =>
      _iShopRepository.deleteShop(params);
}
