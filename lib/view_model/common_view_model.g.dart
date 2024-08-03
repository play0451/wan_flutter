// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'common_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$loginInfoViewModelHash() =>
    r'64bce3ec08a17cd4d2b01d30ce5c72ba876be1cd';

/// See also [LoginInfoViewModel].
@ProviderFor(LoginInfoViewModel)
final loginInfoViewModelProvider =
    AsyncNotifierProvider<LoginInfoViewModel, LoginInfo?>.internal(
  LoginInfoViewModel.new,
  name: r'loginInfoViewModelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$loginInfoViewModelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$LoginInfoViewModel = AsyncNotifier<LoginInfo?>;
String _$loginOutViewModelHash() => r'c9de8a8d8470f6a2eaae1f2708fe341a13df2e3e';

/// See also [LoginOutViewModel].
@ProviderFor(LoginOutViewModel)
final loginOutViewModelProvider =
    AutoDisposeNotifierProvider<LoginOutViewModel, bool?>.internal(
  LoginOutViewModel.new,
  name: r'loginOutViewModelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$loginOutViewModelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$LoginOutViewModel = AutoDisposeNotifier<bool?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
