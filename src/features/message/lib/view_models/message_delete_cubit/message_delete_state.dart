part of 'message_delete_cubit.dart';

class MessageDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const MessageDeleteState({this.formStatus = const InitialFormState()});

  MessageDeleteState copyWith({FormSubmissionState? formStatus}) =>
      MessageDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
