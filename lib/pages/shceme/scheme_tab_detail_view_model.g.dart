// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheme_tab_detail_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$schemeTabDetailEasyRefreshControllerHash() =>
    r'466058e7a87fbc6d3f00a323d508b64c8dde4960';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [schemeTabDetailEasyRefreshController].
@ProviderFor(schemeTabDetailEasyRefreshController)
const schemeTabDetailEasyRefreshControllerProvider =
    SchemeTabDetailEasyRefreshControllerFamily();

/// See also [schemeTabDetailEasyRefreshController].
class SchemeTabDetailEasyRefreshControllerFamily
    extends Family<EasyRefreshController> {
  /// See also [schemeTabDetailEasyRefreshController].
  const SchemeTabDetailEasyRefreshControllerFamily();

  /// See also [schemeTabDetailEasyRefreshController].
  SchemeTabDetailEasyRefreshControllerProvider call(
    int id,
  ) {
    return SchemeTabDetailEasyRefreshControllerProvider(
      id,
    );
  }

  @override
  SchemeTabDetailEasyRefreshControllerProvider getProviderOverride(
    covariant SchemeTabDetailEasyRefreshControllerProvider provider,
  ) {
    return call(
      provider.id,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'schemeTabDetailEasyRefreshControllerProvider';
}

/// See also [schemeTabDetailEasyRefreshController].
class SchemeTabDetailEasyRefreshControllerProvider
    extends AutoDisposeProvider<EasyRefreshController> {
  /// See also [schemeTabDetailEasyRefreshController].
  SchemeTabDetailEasyRefreshControllerProvider(
    int id,
  ) : this._internal(
          (ref) => schemeTabDetailEasyRefreshController(
            ref as SchemeTabDetailEasyRefreshControllerRef,
            id,
          ),
          from: schemeTabDetailEasyRefreshControllerProvider,
          name: r'schemeTabDetailEasyRefreshControllerProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$schemeTabDetailEasyRefreshControllerHash,
          dependencies:
              SchemeTabDetailEasyRefreshControllerFamily._dependencies,
          allTransitiveDependencies: SchemeTabDetailEasyRefreshControllerFamily
              ._allTransitiveDependencies,
          id: id,
        );

  SchemeTabDetailEasyRefreshControllerProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final int id;

  @override
  Override overrideWith(
    EasyRefreshController Function(
            SchemeTabDetailEasyRefreshControllerRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: SchemeTabDetailEasyRefreshControllerProvider._internal(
        (ref) => create(ref as SchemeTabDetailEasyRefreshControllerRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<EasyRefreshController> createElement() {
    return _SchemeTabDetailEasyRefreshControllerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SchemeTabDetailEasyRefreshControllerProvider &&
        other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin SchemeTabDetailEasyRefreshControllerRef
    on AutoDisposeProviderRef<EasyRefreshController> {
  /// The parameter `id` of this provider.
  int get id;
}

class _SchemeTabDetailEasyRefreshControllerProviderElement
    extends AutoDisposeProviderElement<EasyRefreshController>
    with SchemeTabDetailEasyRefreshControllerRef {
  _SchemeTabDetailEasyRefreshControllerProviderElement(super.provider);

  @override
  int get id => (origin as SchemeTabDetailEasyRefreshControllerProvider).id;
}

String _$schemeTabDetailViewModelHash() =>
    r'49ef0ebe7d4ef7c2ec60ab5da9bb249074320dc7';

abstract class _$SchemeTabDetailViewModel
    extends BuildlessAutoDisposeAsyncNotifier<List<ArticleInfo>> {
  late final int parentId;

  FutureOr<List<ArticleInfo>> build(
    int parentId,
  );
}

/// See also [SchemeTabDetailViewModel].
@ProviderFor(SchemeTabDetailViewModel)
const schemeTabDetailViewModelProvider = SchemeTabDetailViewModelFamily();

/// See also [SchemeTabDetailViewModel].
class SchemeTabDetailViewModelFamily
    extends Family<AsyncValue<List<ArticleInfo>>> {
  /// See also [SchemeTabDetailViewModel].
  const SchemeTabDetailViewModelFamily();

  /// See also [SchemeTabDetailViewModel].
  SchemeTabDetailViewModelProvider call(
    int parentId,
  ) {
    return SchemeTabDetailViewModelProvider(
      parentId,
    );
  }

  @override
  SchemeTabDetailViewModelProvider getProviderOverride(
    covariant SchemeTabDetailViewModelProvider provider,
  ) {
    return call(
      provider.parentId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'schemeTabDetailViewModelProvider';
}

/// See also [SchemeTabDetailViewModel].
class SchemeTabDetailViewModelProvider
    extends AutoDisposeAsyncNotifierProviderImpl<SchemeTabDetailViewModel,
        List<ArticleInfo>> {
  /// See also [SchemeTabDetailViewModel].
  SchemeTabDetailViewModelProvider(
    int parentId,
  ) : this._internal(
          () => SchemeTabDetailViewModel()..parentId = parentId,
          from: schemeTabDetailViewModelProvider,
          name: r'schemeTabDetailViewModelProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$schemeTabDetailViewModelHash,
          dependencies: SchemeTabDetailViewModelFamily._dependencies,
          allTransitiveDependencies:
              SchemeTabDetailViewModelFamily._allTransitiveDependencies,
          parentId: parentId,
        );

  SchemeTabDetailViewModelProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.parentId,
  }) : super.internal();

  final int parentId;

  @override
  FutureOr<List<ArticleInfo>> runNotifierBuild(
    covariant SchemeTabDetailViewModel notifier,
  ) {
    return notifier.build(
      parentId,
    );
  }

  @override
  Override overrideWith(SchemeTabDetailViewModel Function() create) {
    return ProviderOverride(
      origin: this,
      override: SchemeTabDetailViewModelProvider._internal(
        () => create()..parentId = parentId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        parentId: parentId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<SchemeTabDetailViewModel,
      List<ArticleInfo>> createElement() {
    return _SchemeTabDetailViewModelProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SchemeTabDetailViewModelProvider &&
        other.parentId == parentId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, parentId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin SchemeTabDetailViewModelRef
    on AutoDisposeAsyncNotifierProviderRef<List<ArticleInfo>> {
  /// The parameter `parentId` of this provider.
  int get parentId;
}

class _SchemeTabDetailViewModelProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<SchemeTabDetailViewModel,
        List<ArticleInfo>> with SchemeTabDetailViewModelRef {
  _SchemeTabDetailViewModelProviderElement(super.provider);

  @override
  int get parentId => (origin as SchemeTabDetailViewModelProvider).parentId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
