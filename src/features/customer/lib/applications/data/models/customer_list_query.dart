import 'package:equatable/equatable.dart';

class CustomerListQuery extends Equatable {
  final String? shopId;

  const CustomerListQuery({
    this.shopId,
  });

  @override
  List<Object?> get props => [
        shopId,
      ];
}
