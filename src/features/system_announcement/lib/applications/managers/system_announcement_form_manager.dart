import 'package:system_announcement/data/enums/announcement_type.dart';

import 'package:system_announcement/data/enums/target_audience.dart';

import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

class SystemAnnouncementFormManager {
  SystemAnnouncementFormManager({
    required this.titleFieldCubit,
    required this.isActiveSwitchCubit,
    required this.startAtFieldCubit,
    required this.endAtFieldCubit,
    required this.announcementTypeFieldCubit,
    required this.targetAudienceFieldCubit,
    required this.messageFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit titleFieldCubit;

  final SwitchCubit isActiveSwitchCubit;

  final DateTimeCubit startAtFieldCubit;

  final DateTimeCubit endAtFieldCubit;

  final EnumOptionCubit<AnnouncementType> announcementTypeFieldCubit;

  final EnumOptionCubit<TargetAudience> targetAudienceFieldCubit;

  final TextFieldCubit messageFieldCubit;

  // ------- Getters -------

  TextFieldCubit get titleCubit => titleFieldCubit;

  SwitchCubit get isActiveCubit => isActiveSwitchCubit;

  DateTimeCubit get startAtCubit => startAtFieldCubit;

  DateTimeCubit get endAtCubit => endAtFieldCubit;

  EnumOptionCubit<AnnouncementType> get announcementTypeCubit =>
      announcementTypeFieldCubit;

  EnumOptionCubit<TargetAudience> get targetAudienceCubit =>
      targetAudienceFieldCubit;

  TextFieldCubit get messageCubit => messageFieldCubit;

  // ------- Value getters -------

  String? get title => titleFieldCubit.state.value;

  bool? get isActive => isActiveSwitchCubit.state.value;

  DateTime? get startAt => startAtFieldCubit.state.value;

  DateTime? get endAt => endAtFieldCubit.state.value;

  AnnouncementType? get announcementType =>
      announcementTypeFieldCubit.state.selectedOption?.type;

  TargetAudience? get targetAudience =>
      targetAudienceFieldCubit.state.selectedOption?.type;

  String? get message => messageFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      titleFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    titleFieldCubit.clear();

    isActiveSwitchCubit.clear();

    startAtFieldCubit.clear();

    endAtFieldCubit.clear();

    announcementTypeFieldCubit.unSelectOption();

    targetAudienceFieldCubit.unSelectOption();

    messageFieldCubit.clear();

    debugPrint('SystemAnnouncementFormManager | clear |'
        '\n title: ${titleFieldCubit.state.value}'
        '\n isActive: ${isActiveSwitchCubit.state.value}'
        '\n startAt: ${startAtFieldCubit.state.value}'
        '\n endAt: ${endAtFieldCubit.state.value}'
        '\n announcementType: ${announcementTypeFieldCubit.state.selectedOption?.type?.name}'
        '\n targetAudience: ${targetAudienceFieldCubit.state.selectedOption?.type?.name}'
        '\n message: ${messageFieldCubit.state.value}');
  }

  /// ------- Get SystemAnnouncementEntity from form -------
  SystemAnnouncementEntity? getSystemAnnouncementEntity({
    String? systemAnnouncementId,
  }) {
    // Validation is only required if creating a new systemAnnouncement
    final bool isCreating = systemAnnouncementId == null;

    if (!validate(isCreating: isCreating)) return null;

    return SystemAnnouncementEntity(
      id: systemAnnouncementId,
      title: title,
      isActive: isActive,
      startAt: startAt,
      endAt: endAt,
      createdAt: isCreating ? DateTime.now() : null,
      announcementType: announcementType,
      targetAudience: targetAudience,
      message: message,
    );
  }
}
