import 'package:equatable/equatable.dart';

class ReferralDeleteData extends Equatable {
  final String referralId;

  final String? imgUrl;

  const ReferralDeleteData({required this.referralId, this.imgUrl});

  @override
  List<Object?> get props => [referralId, imgUrl];
}
