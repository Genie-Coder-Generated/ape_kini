import 'package:equatable/equatable.dart';

class ShopProfileDeleteData extends Equatable {
  final String shopProfileId;

  final String? imgUrl;

  const ShopProfileDeleteData({required this.shopProfileId, this.imgUrl});

  @override
  List<Object?> get props => [shopProfileId, imgUrl];
}
