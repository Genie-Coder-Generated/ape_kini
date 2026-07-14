import 'package:equatable/equatable.dart';

class ChatDeleteData extends Equatable {
  final String chatId;

  final String? imgUrl;

  const ChatDeleteData({required this.chatId, this.imgUrl});

  @override
  List<Object?> get props => [chatId, imgUrl];
}
