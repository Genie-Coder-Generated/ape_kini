import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:cart/domain/entities/cart_entity.dart';
import 'package:cart/domain/repositories/i_repositories/i_cart_repository.dart';
import 'package:cart/applications/data/models/cart_query.dart';

class GetCart implements IEitherUseCase<CartEntity, CartQuery> {
  final ICartRepository _iCartRepository;

  GetCart(this._iCartRepository);

  @override
  Future<Either<IFailure, CartEntity>> call(CartQuery params) async =>
      _iCartRepository.getCart(params);
}
