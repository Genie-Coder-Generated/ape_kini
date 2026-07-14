import 'package:equatable/equatable.dart';

class DueDeleteImage extends Equatable {
  final String? dueId;

  final String shopId;
  final String customerId;

  final String? imgUrl;

  const DueDeleteImage(
      {this.dueId,
      required this.shopId,
      required this.customerId,
      this.imgUrl});

  @override
  List<Object?> get props => [dueId, shopId, customerId, imgUrl];
}
