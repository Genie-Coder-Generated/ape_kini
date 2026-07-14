import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:cart_item/applications/data/models/cart_item_form_data.dart';
import 'package:cart_item/domain/repositories/i_repositories/i_cart_item_repository.dart';

class SaveCartItem implements IEitherUseCase<String, CartItemFormData> {
  final ICartItemRepository _iCartItemRepository;

  SaveCartItem(this._iCartItemRepository);

  @override
  Future<Either<IFailure, String>> call(CartItemFormData params) async =>
      _iCartItemRepository.saveCartItem(params);
}
