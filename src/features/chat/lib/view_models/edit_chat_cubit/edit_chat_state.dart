part of 'edit_chat_cubit.dart';

class EditChatState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? chatId;

  const EditChatState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.chatId,
  });

  EditChatState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? chatId,
  }) {
    return EditChatState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      chatId: chatId ?? this.chatId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        chatId,
      ];
}
