import 'package:customer/applications/data/models/customer_image_data.dart';
import 'package:customer/constants/customer_txt_const.dart';
import 'package:customer/domain/usecases/delete_customer_image.dart';
import 'package:customer/domain/usecases/upload_customer_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class CustomerImageManager {
  final DeleteCustomerImage deleteCustomerImage;
  final UploadCustomerImage uploadCustomerImage;

  CustomerImageManager({
    required this.uploadCustomerImage,
    required this.deleteCustomerImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required CustomerImageData customerImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadCustomerImage(customerImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: CustomerTxtConst.customerImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteCustomerImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
