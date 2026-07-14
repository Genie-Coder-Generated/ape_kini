import 'package:equatable/equatable.dart';
import 'package:referral/domain/entities/referral_entity.dart';

class ReferralFormData extends Equatable {
  final ReferralEntity referralEntity;

  const ReferralFormData({
    required this.referralEntity,
  });

  @override
  List<Object?> get props => [
        referralEntity,
      ];
}
