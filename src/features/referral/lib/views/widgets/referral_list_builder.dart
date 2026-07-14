import 'package:flutter/material.dart';
import 'package:referral/domain/entities/referral_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:referral/views/widgets/referral_list_item.dart';

class ReferralListBuilder extends StatelessWidget {
  const ReferralListBuilder({super.key, required this.referrals});

  final List<ReferralEntity> referrals;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<ReferralEntity>(
      listData: referrals,
      child: (ReferralEntity referral) => ReferralListItem(referral: referral),
    );
  }
}
