import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_profile/shop_profile.dart';
import 'package:shop_profile/applications/data/models/shop_profile_delete_data.dart';
import 'package:shop_profile/applications/managers/shop_profile_data_manager.dart';
import 'package:shop_profile/applications/data/builders/i_builder/i_shop_profile_data_builder.dart';
import 'package:shop_profile/applications/managers/shop_profile_form_manager.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:shop_profile/applications/managers/shop_profile_image_state_manager.dart';

part 'shop_profile_delete_state.dart';

class ShopProfileDeleteCubit extends Cubit<ShopProfileDeleteState> {
  ShopProfileDeleteCubit({
    required this.shopProfileFormManager,
    required this.shopProfileDataBuilder,
    required this.shopProfileDataManager,
    required this.shopProfileImageStateManager,
  }) : super(const ShopProfileDeleteState());

  final ShopProfileFormManager shopProfileFormManager;
  final ShopProfileDataManager shopProfileDataManager;
  final IShopProfileDataBuilder shopProfileDataBuilder;

  final ShopProfileImageStateManager shopProfileImageStateManager;

  ImageFieldCubit get logoUrlFieldCubit => shopProfileFormManager.logoUrlCubit;

  ImageFieldCubit get coverImageFieldCubit =>
      shopProfileFormManager.coverImageCubit;

  List<ImageFieldCubit> get galleryFieldCubit =>
      shopProfileFormManager.galleryCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteShopProfileFromForm({
    required String shopProfileId,
  }) async {
    await deleteShopProfile(
      shopProfileId: shopProfileId,
      logoUrl: logoUrlFieldCubit.state.imageUrl,
      logoUrlCubit: logoUrlFieldCubit,
      coverImage: coverImageFieldCubit.state.imageUrl,
      coverImageCubit: coverImageFieldCubit,
      gallery: galleryFieldCubit
          .map((cubit) => cubit.state.imageUrl)
          .whereType<String>()
          .toList(),
      galleryCubit: galleryFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteShopProfileByEntity({
    required ShopProfileEntity shopProfileEntity,
  }) async {
    await deleteShopProfile(
      shopProfileId: shopProfileEntity.id,
      logoUrl: shopProfileEntity.logoUrl,
      coverImage: shopProfileEntity.coverImage,
      gallery: shopProfileEntity.gallery,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteShopProfile({
    required String? shopProfileId,
    String? logoUrl,
    ImageFieldCubit? logoUrlCubit,
    String? coverImage,
    ImageFieldCubit? coverImageCubit,
    List<String>? gallery,
    List<ImageFieldCubit>? galleryCubit,
  }) async {
    final ShopProfileDeleteData? deleteData = _buildShopProfileDeleteData(
      shopProfileId: shopProfileId,
    );

    if (deleteData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Missing required data identifiers.')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      await Future.wait([
        // 1. Erase ShopProfile document data
        shopProfileDataManager.deleteShopProfileInfo(
          shopProfileDeleteData: deleteData,
        ),

        // 2. Clean up ShopProfile Images

        shopProfileImageStateManager.deleteImage(
          imgUrl: logoUrl,
          cubit: logoUrlCubit,
        ),

        shopProfileImageStateManager.deleteImage(
          imgUrl: coverImage,
          cubit: coverImageCubit,
        ),

        shopProfileImageStateManager.deleteListImage(
          imgUrls: gallery,
          cubits: galleryCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('ShopProfileDeleteCubit | deleteShopProfile | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  ShopProfileDeleteData? _buildShopProfileDeleteData({
    required String? shopProfileId,
  }) {
    return shopProfileDataBuilder.buildDeleteData(
      shopProfileId: shopProfileId,
    );
  }
}
