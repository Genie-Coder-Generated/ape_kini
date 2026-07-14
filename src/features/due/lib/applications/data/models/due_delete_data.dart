import 'package:equatable/equatable.dart';

class DueDeleteData extends Equatable {
  final String dueId;

  final String shopId;
  final String customerId;
  final String? imgUrl;

  const DueDeleteData(
      {required this.dueId,
      required this.shopId,
      required this.customerId,
      this.imgUrl});

  @override
  List<Object?> get props => [dueId, shopId, customerId, imgUrl];
}
