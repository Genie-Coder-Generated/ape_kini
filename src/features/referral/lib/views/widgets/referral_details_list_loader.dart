import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:referral/domain/entities/referral_entity.dart';
import 'package:referral/view_models/referral_list_cubit/referral_list_cubit.dart';
import 'package:referral/views/widgets/referral_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class ReferralDetailsListLoader extends StatelessWidget {
  const ReferralDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReferralListCubit, ReferralListState>(
        bloc: context.read<ReferralListCubit>()..loadAllReferrals(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is ReferralListLoaded) {
            final List<ReferralEntity> referrals = state.referralList;
            debugPrint('ReferralList | referrals length: ${referrals.length}');

            return ReferralDetailsListBuilder(referrals: referrals);
          } else if (state is ReferralListLoading) {
            return const BuildLoading();
          } else if (state is ReferralListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Referral Available.');
          }
        });
  }
}
