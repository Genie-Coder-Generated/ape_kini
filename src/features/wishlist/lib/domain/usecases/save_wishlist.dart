import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:wishlist/applications/data/models/wishlist_form_data.dart';
import 'package:wishlist/domain/repositories/i_repositories/i_wishlist_repository.dart';

class SaveWishlist implements IEitherUseCase<String, WishlistFormData> {
  final IWishlistRepository _iWishlistRepository;

  SaveWishlist(this._iWishlistRepository);

  @override
  Future<Either<IFailure, String>> call(WishlistFormData params) async =>
      _iWishlistRepository.saveWishlist(params);
}
