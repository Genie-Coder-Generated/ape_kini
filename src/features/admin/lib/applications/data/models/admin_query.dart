import 'package:equatable/equatable.dart';

class AdminQuery extends Equatable {
  final String? adminId;

  const AdminQuery({
    this.adminId,
  });

  @override
  List<Object?> get props => [
        adminId,
      ];
}
