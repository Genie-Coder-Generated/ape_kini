import 'package:equatable/equatable.dart';

class ShopProfileDeleteImage extends Equatable {
  final String? shopProfileId;

  final String? imgUrl;

  const ShopProfileDeleteImage({this.shopProfileId, this.imgUrl});

  @override
  List<Object?> get props => [shopProfileId, imgUrl];
}
