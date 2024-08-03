// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$homeRefreshControllerHash() =>
    r'96741a8a3329633a74dbc70b5f5feb4b71ed1508';

/// See also [homeRefreshController].
@ProviderFor(homeRefreshController)
final homeRefreshControllerProvider =
    AutoDisposeProvider<EasyRefreshController>.internal(
  homeRefreshController,
  name: r'homeRefreshControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$homeRefreshControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef HomeRefreshControllerRef
    = AutoDisposeProviderRef<EasyRefreshController>;
String _$homeViewModelHash() => r'6bc8e8f98fb7d36c705111552a125182581c9e59';

/// See also [HomeViewModel].
@ProviderFor(HomeViewModel)
final homeViewModelProvider = AutoDisposeAsyncNotifierProvider<HomeViewModel,
    List<HomeListItem>>.internal(
  HomeViewModel.new,
  name: r'homeViewModelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$homeViewModelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$HomeViewModel = AutoDisposeAsyncNotifier<List<HomeListItem>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
