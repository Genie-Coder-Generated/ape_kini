import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:support_ticket/applications/data/models/support_ticket_image_data.dart';

abstract class ISupportTicketImageRepository {
  Future<Either<IFailure, String>> uploadSupportTicketImage(
      SupportTicketImageData supportTicketImageData);
  Future<Either<IFailure, bool>> deleteSupportTicketImage(String imgUrl);
}
