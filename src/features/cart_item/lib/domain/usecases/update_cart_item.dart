import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:cart_item/applications/data/models/cart_item_form_data.dart';
import 'package:cart_item/domain/repositories/i_repositories/i_cart_item_repository.dart';

class UpdateCartItem implements IEitherUseCase<bool, CartItemFormData> {
  final ICartItemRepository _iCartItemRepository;

  UpdateCartItem(this._iCartItemRepository);

  @override
  Future<Either<IFailure, bool>> call(CartItemFormData params) async =>
      _iCartItemRepository.updateCartItem(params);
}
