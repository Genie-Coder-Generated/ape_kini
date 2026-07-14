import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:favourite_shop/favourite_shop.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_delete_data.dart';
import 'package:favourite_shop/applications/managers/favourite_shop_data_manager.dart';
import 'package:favourite_shop/applications/data/builders/i_builder/i_favourite_shop_data_builder.dart';
import 'package:favourite_shop/applications/managers/favourite_shop_form_manager.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:favourite_shop/applications/managers/favourite_shop_image_state_manager.dart';

part 'favourite_shop_delete_state.dart';

class FavouriteShopDeleteCubit extends Cubit<FavouriteShopDeleteState> {
  FavouriteShopDeleteCubit({
    required this.favouriteShopFormManager,
    required this.favouriteShopDataBuilder,
    required this.favouriteShopDataManager,
    required this.favouriteShopImageStateManager,
  }) : super(const FavouriteShopDeleteState());

  final FavouriteShopFormManager favouriteShopFormManager;
  final FavouriteShopDataManager favouriteShopDataManager;
  final IFavouriteShopDataBuilder favouriteShopDataBuilder;

  final FavouriteShopImageStateManager favouriteShopImageStateManager;

  ImageFieldCubit get imgUrlFieldCubit => favouriteShopFormManager.imgUrlCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteFavouriteShopFromForm({
    required String favouriteShopId,
  }) async {
    await deleteFavouriteShop(
      favouriteShopId: favouriteShopId,
      imgUrl: imgUrlFieldCubit.state.imageUrl,
      imgUrlCubit: imgUrlFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteFavouriteShopByEntity({
    required FavouriteShopEntity favouriteShopEntity,
  }) async {
    await deleteFavouriteShop(
      favouriteShopId: favouriteShopEntity.shopId,
      imgUrl: favouriteShopEntity.imgUrl,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteFavouriteShop({
    required String? favouriteShopId,
    String? imgUrl,
    ImageFieldCubit? imgUrlCubit,
  }) async {
    final FavouriteShopDeleteData? deleteData = _buildFavouriteShopDeleteData(
      favouriteShopId: favouriteShopId,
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
        // 1. Erase FavouriteShop document data
        favouriteShopDataManager.deleteFavouriteShopInfo(
          favouriteShopDeleteData: deleteData,
        ),

        // 2. Clean up FavouriteShop Images

        favouriteShopImageStateManager.deleteImage(
          imgUrl: imgUrl,
          cubit: imgUrlCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('FavouriteShopDeleteCubit | deleteFavouriteShop | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  FavouriteShopDeleteData? _buildFavouriteShopDeleteData({
    required String? favouriteShopId,
  }) {
    return favouriteShopDataBuilder.buildDeleteData(
      favouriteShopId: favouriteShopId,
    );
  }
}
