import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:cart/domain/entities/cart_entity.dart';
import 'package:cart/domain/repositories/i_repositories/i_cart_repository.dart';
import 'package:cart/applications/data/models/cart_list_query.dart';

class GetStreamAllCarts
    implements IOptionStreamUseCase<List<CartEntity>, CartListQuery> {
  final ICartRepository _iCartRepository;

  GetStreamAllCarts(this._iCartRepository);

  @override
  Option<Stream<List<CartEntity>>> call(CartListQuery params) =>
      _iCartRepository.getStreamAllCarts(params);
}
