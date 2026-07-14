import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';
import 'package:wishlist/domain/repositories/i_repositories/i_wishlist_repository.dart';
import 'package:wishlist/applications/data/models/wishlist_list_query.dart';

class GetStreamAllWishlists
    implements IOptionStreamUseCase<List<WishlistEntity>, WishlistListQuery> {
  final IWishlistRepository _iWishlistRepository;

  GetStreamAllWishlists(this._iWishlistRepository);

  @override
  Option<Stream<List<WishlistEntity>>> call(WishlistListQuery params) =>
      _iWishlistRepository.getStreamAllWishlists(params);
}
