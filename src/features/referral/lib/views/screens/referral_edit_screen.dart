import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:referral/view_models/edit_referral_cubit/edit_referral_cubit.dart';
import 'package:referral/view_models/referral_selection_cubit/referral_selection_cubit.dart';
import 'package:referral/domain/entities/referral_entity.dart';
import 'package:referral/views/widgets/referral_edit_form.dart';

class ReferralEditScreen extends StatelessWidget {
  const ReferralEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReferralSelectionCubit, ReferralSelectionState>(
      builder: (context, state) {
        final ReferralEntity? referral = _getSelectedReferral(state);

        return WidgetInitializer<ReferralEntity?>(
          args: referral,
          onInit: (entity) =>
              context.read<EditReferralCubit>().initialize(entity),
          // Referral Edit Form to Add or Update Referral Info
          child: ReferralEditForm(referral: referral),
        );
      },
    );
  }

  ReferralEntity? _getSelectedReferral(ReferralSelectionState state) {
    return state is ReferralSelected ? state.referralEntity : null;
  }
}
