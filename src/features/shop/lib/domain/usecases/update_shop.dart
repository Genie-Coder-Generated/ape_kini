import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shop/applications/data/models/shop_form_data.dart';
import 'package:shop/domain/repositories/i_repositories/i_shop_repository.dart';

class UpdateShop implements IEitherUseCase<bool, ShopFormData> {
  final IShopRepository _iShopRepository;

  UpdateShop(this._iShopRepository);

  @override
  Future<Either<IFailure, bool>> call(ShopFormData params) async =>
      _iShopRepository.updateShop(params);
}
