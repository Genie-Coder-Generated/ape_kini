import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';
import 'package:wishlist/domain/repositories/i_repositories/i_wishlist_repository.dart';
import 'package:wishlist/applications/data/models/wishlist_query.dart';

class GetWishlist implements IEitherUseCase<WishlistEntity, WishlistQuery> {
  final IWishlistRepository _iWishlistRepository;

  GetWishlist(this._iWishlistRepository);

  @override
  Future<Either<IFailure, WishlistEntity>> call(WishlistQuery params) async =>
      _iWishlistRepository.getWishlist(params);
}
