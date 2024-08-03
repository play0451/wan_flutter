// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'article_list_item_widget_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$articleListItemWidgetViewModelHash() =>
    r'abf17b75349794a76c9b7a529d6c27ede6b45c4e';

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

abstract class _$ArticleListItemWidgetViewModel
    extends BuildlessAutoDisposeNotifier<ArticleListItemData?> {
  late final ArticleListItemData? item;

  ArticleListItemData? build(
    ArticleListItemData? item,
  );
}

/// See also [ArticleListItemWidgetViewModel].
@ProviderFor(ArticleListItemWidgetViewModel)
const articleListItemWidgetViewModelProvider =
    ArticleListItemWidgetViewModelFamily();

/// See also [ArticleListItemWidgetViewModel].
class ArticleListItemWidgetViewModelFamily
    extends Family<ArticleListItemData?> {
  /// See also [ArticleListItemWidgetViewModel].
  const ArticleListItemWidgetViewModelFamily();

  /// See also [ArticleListItemWidgetViewModel].
  ArticleListItemWidgetViewModelProvider call(
    ArticleListItemData? item,
  ) {
    return ArticleListItemWidgetViewModelProvider(
      item,
    );
  }

  @override
  ArticleListItemWidgetViewModelProvider getProviderOverride(
    covariant ArticleListItemWidgetViewModelProvider provider,
  ) {
    return call(
      provider.item,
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
  String? get name => r'articleListItemWidgetViewModelProvider';
}

/// See also [ArticleListItemWidgetViewModel].
class ArticleListItemWidgetViewModelProvider
    extends AutoDisposeNotifierProviderImpl<ArticleListItemWidgetViewModel,
        ArticleListItemData?> {
  /// See also [ArticleListItemWidgetViewModel].
  ArticleListItemWidgetViewModelProvider(
    ArticleListItemData? item,
  ) : this._internal(
          () => ArticleListItemWidgetViewModel()..item = item,
          from: articleListItemWidgetViewModelProvider,
          name: r'articleListItemWidgetViewModelProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$articleListItemWidgetViewModelHash,
          dependencies: ArticleListItemWidgetViewModelFamily._dependencies,
          allTransitiveDependencies:
              ArticleListItemWidgetViewModelFamily._allTransitiveDependencies,
          item: item,
        );

  ArticleListItemWidgetViewModelProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.item,
  }) : super.internal();

  final ArticleListItemData? item;

  @override
  ArticleListItemData? runNotifierBuild(
    covariant ArticleListItemWidgetViewModel notifier,
  ) {
    return notifier.build(
      item,
    );
  }

  @override
  Override overrideWith(ArticleListItemWidgetViewModel Function() create) {
    return ProviderOverride(
      origin: this,
      override: ArticleListItemWidgetViewModelProvider._internal(
        () => create()..item = item,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        item: item,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<ArticleListItemWidgetViewModel,
      ArticleListItemData?> createElement() {
    return _ArticleListItemWidgetViewModelProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ArticleListItemWidgetViewModelProvider &&
        other.item == item;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, item.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ArticleListItemWidgetViewModelRef
    on AutoDisposeNotifierProviderRef<ArticleListItemData?> {
  /// The parameter `item` of this provider.
  ArticleListItemData? get item;
}

class _ArticleListItemWidgetViewModelProviderElement
    extends AutoDisposeNotifierProviderElement<ArticleListItemWidgetViewModel,
        ArticleListItemData?> with ArticleListItemWidgetViewModelRef {
  _ArticleListItemWidgetViewModelProviderElement(super.provider);

  @override
  ArticleListItemData? get item =>
      (origin as ArticleListItemWidgetViewModelProvider).item;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
