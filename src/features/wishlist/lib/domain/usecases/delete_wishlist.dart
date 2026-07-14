import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:wishlist/applications/data/models/wishlist_delete_data.dart';
import 'package:wishlist/domain/repositories/i_repositories/i_wishlist_repository.dart';

class DeleteWishlist implements IEitherUseCase<bool, WishlistDeleteData> {
  final IWishlistRepository _iWishlistRepository;

  DeleteWishlist(this._iWishlistRepository);

  @override
  Future<Either<IFailure, bool>> call(WishlistDeleteData params) async =>
      _iWishlistRepository.deleteWishlist(params);
}
