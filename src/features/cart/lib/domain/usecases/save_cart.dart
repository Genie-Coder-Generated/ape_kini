import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:cart/applications/data/models/cart_form_data.dart';
import 'package:cart/domain/repositories/i_repositories/i_cart_repository.dart';

class SaveCart implements IEitherUseCase<String, CartFormData> {
  final ICartRepository _iCartRepository;

  SaveCart(this._iCartRepository);

  @override
  Future<Either<IFailure, String>> call(CartFormData params) async =>
      _iCartRepository.saveCart(params);
}
