import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wishlist/wishlist.dart';
import 'package:wishlist/applications/data/models/wishlist_delete_data.dart';
import 'package:wishlist/applications/managers/wishlist_data_manager.dart';
import 'package:wishlist/applications/data/builders/i_builder/i_wishlist_data_builder.dart';
import 'package:wishlist/applications/managers/wishlist_form_manager.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'wishlist_delete_state.dart';

class WishlistDeleteCubit extends Cubit<WishlistDeleteState> {
  WishlistDeleteCubit({
    required this.wishlistFormManager,
    required this.wishlistDataBuilder,
    required this.wishlistDataManager,
  }) : super(const WishlistDeleteState());

  final WishlistFormManager wishlistFormManager;
  final WishlistDataManager wishlistDataManager;
  final IWishlistDataBuilder wishlistDataBuilder;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteWishlistFromForm({
    required String wishlistId,
  }) async {
    await deleteWishlist(
      wishlistId: wishlistId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteWishlistByEntity({
    required WishlistEntity wishlistEntity,
  }) async {
    await deleteWishlist(
      wishlistId: wishlistEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteWishlist({
    required String? wishlistId,
  }) async {
    final WishlistDeleteData? deleteData = _buildWishlistDeleteData(
      wishlistId: wishlistId,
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
        // 1. Erase Wishlist document data
        wishlistDataManager.deleteWishlistInfo(
          wishlistDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('WishlistDeleteCubit | deleteWishlist | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  WishlistDeleteData? _buildWishlistDeleteData({
    required String? wishlistId,
  }) {
    return wishlistDataBuilder.buildDeleteData(
      wishlistId: wishlistId,
    );
  }
}
