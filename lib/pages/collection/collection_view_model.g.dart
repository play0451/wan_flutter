// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collection_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$collectionPageRefreshControllerHash() =>
    r'2e377db617449338da0b45c69416daeefa912f2f';

/// See also [collectionPageRefreshController].
@ProviderFor(collectionPageRefreshController)
final collectionPageRefreshControllerProvider =
    AutoDisposeProvider<EasyRefreshController>.internal(
  collectionPageRefreshController,
  name: r'collectionPageRefreshControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$collectionPageRefreshControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CollectionPageRefreshControllerRef
    = AutoDisposeProviderRef<EasyRefreshController>;
String _$collectionViewModelHash() =>
    r'10922699e501e8a337235916f6e913c02080785d';

/// See also [CollectionViewModel].
@ProviderFor(CollectionViewModel)
final collectionViewModelProvider = AutoDisposeAsyncNotifierProvider<
    CollectionViewModel, List<ArticleListItemData>>.internal(
  CollectionViewModel.new,
  name: r'collectionViewModelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$collectionViewModelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CollectionViewModel
    = AutoDisposeAsyncNotifier<List<ArticleListItemData>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
