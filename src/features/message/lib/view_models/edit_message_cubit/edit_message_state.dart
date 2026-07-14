part of 'edit_message_cubit.dart';

class EditMessageState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? messageId;
  final String? chatId;

  const EditMessageState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.messageId,
    this.chatId,
  });

  EditMessageState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? messageId,
    String? chatId,
  }) {
    return EditMessageState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      messageId: messageId ?? this.messageId,
      chatId: chatId ?? this.chatId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        messageId,
        chatId,
      ];
}
