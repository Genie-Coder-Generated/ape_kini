import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:referral/domain/entities/referral_entity.dart';
import 'package:referral/view_models/referral_selection_cubit/referral_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class ReferralListItem extends StatelessWidget {
  const ReferralListItem({
    super.key,
    required this.referral,
  });

  final ReferralEntity referral;

  @override
  Widget build(BuildContext context) {
    // ToDo! Add Your Required List Item Design
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ListTile(
          onTap: () => context
              .read<ReferralSelectionCubit>()
              .selectReferral(referralEntity: referral),
          contentPadding: const EdgeInsets.all(16.0),
          title: Text(
            referral.referralCode ?? 'Referral Code',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            referral.status?.name ?? 'Status',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            referral.rewardAmount?.toFormattedString() ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
