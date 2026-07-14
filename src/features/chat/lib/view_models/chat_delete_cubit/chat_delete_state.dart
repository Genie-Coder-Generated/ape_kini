part of 'chat_delete_cubit.dart';

class ChatDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const ChatDeleteState({this.formStatus = const InitialFormState()});

  ChatDeleteState copyWith({FormSubmissionState? formStatus}) =>
      ChatDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
