import 'package:equatable/equatable.dart';

class ShopProfileQuery extends Equatable {
  final String? shopProfileId;

  const ShopProfileQuery({
    this.shopProfileId,
  });

  @override
  List<Object?> get props => [
        shopProfileId,
      ];
}
