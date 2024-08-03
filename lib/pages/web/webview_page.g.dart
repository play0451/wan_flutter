// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webview_page.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$webViewLoadProgressHash() =>
    r'3db402beb563f6f0c1f0e3801506a6a399dfbaf5';

/// See also [WebViewLoadProgress].
@ProviderFor(WebViewLoadProgress)
final webViewLoadProgressProvider =
    AutoDisposeNotifierProvider<WebViewLoadProgress, double>.internal(
  WebViewLoadProgress.new,
  name: r'webViewLoadProgressProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$webViewLoadProgressHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$WebViewLoadProgress = AutoDisposeNotifier<double>;
String _$webviewCanGoBackHash() => r'9fa4c53380b143773a9dad0b95dbdb59962e0502';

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

abstract class _$WebviewCanGoBack
    extends BuildlessAutoDisposeAsyncNotifier<bool> {
  late final WebViewController controller;

  FutureOr<bool> build(
    WebViewController controller,
  );
}

/// See also [WebviewCanGoBack].
@ProviderFor(WebviewCanGoBack)
const webviewCanGoBackProvider = WebviewCanGoBackFamily();

/// See also [WebviewCanGoBack].
class WebviewCanGoBackFamily extends Family<AsyncValue<bool>> {
  /// See also [WebviewCanGoBack].
  const WebviewCanGoBackFamily();

  /// See also [WebviewCanGoBack].
  WebviewCanGoBackProvider call(
    WebViewController controller,
  ) {
    return WebviewCanGoBackProvider(
      controller,
    );
  }

  @override
  WebviewCanGoBackProvider getProviderOverride(
    covariant WebviewCanGoBackProvider provider,
  ) {
    return call(
      provider.controller,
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
  String? get name => r'webviewCanGoBackProvider';
}

/// See also [WebviewCanGoBack].
class WebviewCanGoBackProvider
    extends AutoDisposeAsyncNotifierProviderImpl<WebviewCanGoBack, bool> {
  /// See also [WebviewCanGoBack].
  WebviewCanGoBackProvider(
    WebViewController controller,
  ) : this._internal(
          () => WebviewCanGoBack()..controller = controller,
          from: webviewCanGoBackProvider,
          name: r'webviewCanGoBackProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$webviewCanGoBackHash,
          dependencies: WebviewCanGoBackFamily._dependencies,
          allTransitiveDependencies:
              WebviewCanGoBackFamily._allTransitiveDependencies,
          controller: controller,
        );

  WebviewCanGoBackProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.controller,
  }) : super.internal();

  final WebViewController controller;

  @override
  FutureOr<bool> runNotifierBuild(
    covariant WebviewCanGoBack notifier,
  ) {
    return notifier.build(
      controller,
    );
  }

  @override
  Override overrideWith(WebviewCanGoBack Function() create) {
    return ProviderOverride(
      origin: this,
      override: WebviewCanGoBackProvider._internal(
        () => create()..controller = controller,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        controller: controller,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<WebviewCanGoBack, bool>
      createElement() {
    return _WebviewCanGoBackProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is WebviewCanGoBackProvider && other.controller == controller;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, controller.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin WebviewCanGoBackRef on AutoDisposeAsyncNotifierProviderRef<bool> {
  /// The parameter `controller` of this provider.
  WebViewController get controller;
}

class _WebviewCanGoBackProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<WebviewCanGoBack, bool>
    with WebviewCanGoBackRef {
  _WebviewCanGoBackProviderElement(super.provider);

  @override
  WebViewController get controller =>
      (origin as WebviewCanGoBackProvider).controller;
}

String _$webviewCanGoForwardHash() =>
    r'7628348ba1d1e0e9ec083b9660ebb0c3a1f6824d';

abstract class _$WebviewCanGoForward
    extends BuildlessAutoDisposeAsyncNotifier<bool> {
  late final WebViewController controller;

  FutureOr<bool> build(
    WebViewController controller,
  );
}

/// See also [WebviewCanGoForward].
@ProviderFor(WebviewCanGoForward)
const webviewCanGoForwardProvider = WebviewCanGoForwardFamily();

/// See also [WebviewCanGoForward].
class WebviewCanGoForwardFamily extends Family<AsyncValue<bool>> {
  /// See also [WebviewCanGoForward].
  const WebviewCanGoForwardFamily();

  /// See also [WebviewCanGoForward].
  WebviewCanGoForwardProvider call(
    WebViewController controller,
  ) {
    return WebviewCanGoForwardProvider(
      controller,
    );
  }

  @override
  WebviewCanGoForwardProvider getProviderOverride(
    covariant WebviewCanGoForwardProvider provider,
  ) {
    return call(
      provider.controller,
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
  String? get name => r'webviewCanGoForwardProvider';
}

/// See also [WebviewCanGoForward].
class WebviewCanGoForwardProvider
    extends AutoDisposeAsyncNotifierProviderImpl<WebviewCanGoForward, bool> {
  /// See also [WebviewCanGoForward].
  WebviewCanGoForwardProvider(
    WebViewController controller,
  ) : this._internal(
          () => WebviewCanGoForward()..controller = controller,
          from: webviewCanGoForwardProvider,
          name: r'webviewCanGoForwardProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$webviewCanGoForwardHash,
          dependencies: WebviewCanGoForwardFamily._dependencies,
          allTransitiveDependencies:
              WebviewCanGoForwardFamily._allTransitiveDependencies,
          controller: controller,
        );

  WebviewCanGoForwardProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.controller,
  }) : super.internal();

  final WebViewController controller;

  @override
  FutureOr<bool> runNotifierBuild(
    covariant WebviewCanGoForward notifier,
  ) {
    return notifier.build(
      controller,
    );
  }

  @override
  Override overrideWith(WebviewCanGoForward Function() create) {
    return ProviderOverride(
      origin: this,
      override: WebviewCanGoForwardProvider._internal(
        () => create()..controller = controller,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        controller: controller,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<WebviewCanGoForward, bool>
      createElement() {
    return _WebviewCanGoForwardProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is WebviewCanGoForwardProvider &&
        other.controller == controller;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, controller.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin WebviewCanGoForwardRef on AutoDisposeAsyncNotifierProviderRef<bool> {
  /// The parameter `controller` of this provider.
  WebViewController get controller;
}

class _WebviewCanGoForwardProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<WebviewCanGoForward, bool>
    with WebviewCanGoForwardRef {
  _WebviewCanGoForwardProviderElement(super.provider);

  @override
  WebViewController get controller =>
      (origin as WebviewCanGoForwardProvider).controller;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
