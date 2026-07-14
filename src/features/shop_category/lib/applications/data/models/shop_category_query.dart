import 'package:equatable/equatable.dart';

class ShopCategoryQuery extends Equatable {
  final String? shopCategoryId;

  const ShopCategoryQuery({
    this.shopCategoryId,
  });

  @override
  List<Object?> get props => [
        shopCategoryId,
      ];
}
