import 'package:equatable/equatable.dart';

class DueListQuery extends Equatable {
  final String? shopId;
  final String? customerId;

  const DueListQuery({
    this.shopId,
    this.customerId,
  });

  @override
  List<Object?> get props => [
        shopId,
        customerId,
      ];
}
