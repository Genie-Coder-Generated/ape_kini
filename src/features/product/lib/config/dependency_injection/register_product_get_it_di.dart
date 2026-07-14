// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_product_get_it_di.dart';
import 'register_product_form_fields_get_it_di.dart';

import 'register_product_get_it_di_fire_store_data_source.dart';

import 'package:product/product.dart';
import 'package:product/constants/product_di_keys.dart';

import 'package:product/applications/data/builders/i_builder/i_product_data_builder.dart';
import 'package:product/applications/data/builders/product_data_builder.dart';

import 'package:product/applications/managers/product_data_manager.dart';
import 'package:product/applications/managers/product_form_manager.dart';

import 'package:product/domain/usecases/save_product.dart';
import 'package:product/domain/usecases/update_product.dart';
import 'package:product/domain/usecases/delete_product.dart';

import 'package:product/domain/usecases/get_stream_all_products.dart';

import 'package:product/view_models/product_list_cubit/product_list_cubit.dart';
import 'package:product/view_models/product_selection_cubit/product_selection_cubit.dart';
import 'package:product/view_models/edit_product_cubit/edit_product_cubit.dart';
import 'package:product/view_models/product_delete_cubit/product_delete_cubit.dart';

import 'package:product/domain/usecases/upload_product_image.dart';
import 'package:product/domain/usecases/delete_product_image.dart';
import 'package:product/applications/managers/product_image_manager.dart';
import 'package:product/applications/managers/product_image_state_manager.dart';
import 'package:product/domain/repositories/i_repositories/i_product_image_repository.dart';

import 'package:product/data/data_sources/fire_storage_data_sources/i_data_sources/i_product_image_service.dart';
import 'package:product/data/data_sources/fire_storage_data_sources/product_image_service_fire_storage_data_source_impl.dart';
import 'package:product/domain/repositories/product_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:product/config/dependency_injection/register_product_unit_form_fields_get_it_di.dart';
import 'package:product/config/dependency_injection/register_product_snapshot_form_fields_get_it_di.dart';
import 'package:product/config/dependency_injection/register_product_variant_form_fields_get_it_di.dart';
import 'package:product/config/dependency_injection/register_stock_form_fields_get_it_di.dart';
import 'package:product/config/dependency_injection/register_selling_measurement_form_fields_get_it_di.dart';
import 'package:product/config/dependency_injection/register_selling_unit_form_fields_get_it_di.dart';
import 'package:product/config/dependency_injection/register_product_offer_form_fields_get_it_di.dart';
import 'package:product/config/dependency_injection/register_discount_form_fields_get_it_di.dart';
import 'package:product/config/dependency_injection/register_product_form_fields_get_it_di.dart';

void registerProductGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Product Dependency Injection ----------------

  // 🗄 Data Sources

  registerProductGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveProduct>(() => SaveProduct(sl()));
  sl.registerLazySingleton<UpdateProduct>(() => UpdateProduct(sl()));
  sl.registerLazySingleton<DeleteProduct>(() => DeleteProduct(sl()));

  sl.registerLazySingleton<GetStreamAllProducts>(
      () => GetStreamAllProducts(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadProductImage>(() => UploadProductImage(sl()));
  sl.registerLazySingleton<DeleteProductImage>(() => DeleteProductImage(sl()));

  // 🎯 Form Fields & Manager register
  registerProductUnitFormFieldsGetItDI();
  registerProductSnapshotFormFieldsGetItDI();
  registerProductVariantFormFieldsGetItDI();
  registerStockFormFieldsGetItDI();
  registerSellingMeasurementFormFieldsGetItDI();
  registerSellingUnitFormFieldsGetItDI();
  registerProductOfferFormFieldsGetItDI();
  registerDiscountFormFieldsGetItDI();
  registerProductFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<ProductDataManager>(
    () => ProductDataManager(
      saveProduct: sl<SaveProduct>(),
      updateProduct: sl<UpdateProduct>(),
      deleteProduct: sl<DeleteProduct>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<ProductImageManager>(
    () => ProductImageManager(
      uploadProductImage: sl<UploadProductImage>(),
      deleteProductImage: sl<DeleteProductImage>(),
    ),
  );

  sl.registerFactory<ProductImageStateManager>(
    () => ProductImageStateManager(
      productDataBuilder: sl<IProductDataBuilder>(),
      productImageManager: sl<ProductImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IProductDataBuilder>(() => ProductDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeProductGetItDI();

  // 📡 View Models

  sl.registerFactory<ProductListCubit>(() => ProductListCubit(
      shopSelectionCubit: sl(),
      getStreamAllProducts: sl<GetStreamAllProducts>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<ProductSelectionCubit>(
      () => ProductSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<ProductDeleteCubit>(
    () => ProductDeleteCubit(
      productFormManager: sl<ProductFormManager>(),
      productDataBuilder: sl<IProductDataBuilder>(),
      productDataManager: sl<ProductDataManager>(),
      productImageStateManager: sl<ProductImageStateManager>(),
      shopSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditProductCubit>(
    () => EditProductCubit(
      productDataBuilder: sl<IProductDataBuilder>(),
      productFormManager: sl<ProductFormManager>(),
      productDataManager: sl<ProductDataManager>(),
      productImageStateManager: sl<ProductImageStateManager>(),
      shopSelectionCubit: sl(),
      shopCategorySelectionCubit: sl(),
      productCategorySelectionCubit: sl(),
      durationUnitSelectionCubit: sl(),
    ),
  );
}
