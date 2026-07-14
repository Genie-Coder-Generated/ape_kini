import 'package:message/data/enums/reaction_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:message/constants/message_reaction_di_keys.dart';
import 'package:message/applications/managers/message_reaction_form_manager.dart';

void registerMessageReactionFormFieldsGetItDI() {
  // 🎯 MessageReaction Form Field Cubits

  sl.registerFactory<EnumOptionCubit<ReactionType>>(
    () => EnumOptionCubit<ReactionType>(),
    instanceName: MessageReactionDIKeys.reactionTypeFieldCubit,
  );

  // 🛠 Managers
  // 📋 MessageReaction Form Manager
  sl.registerLazySingleton<MessageReactionFormManager>(
    () => MessageReactionFormManager(
      reactionTypeFieldCubit: sl<EnumOptionCubit<ReactionType>>(
        instanceName: MessageReactionDIKeys.reactionTypeFieldCubit,
      ),
    ),
  );
}
