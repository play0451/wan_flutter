import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wan_flutter/global.dart';
import 'package:wan_flutter/utils/exts.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

import '../../utils/funcs.dart';
import '../../utils/logger.dart';

part 'webview_page.g.dart';

class WebviewPage extends ConsumerStatefulWidget {
  final String? title;
  final String link;

  const WebviewPage({super.key, this.title, required this.link});

  @override
  ConsumerState createState() {
    return _WebviewPageState();
  }
}

class _WebviewPageState extends ConsumerState<WebviewPage> {
  late final WebViewController _webViewController;

  @override
  void initState() {
    super.initState();

    _initWebviewController();
    _webViewController.loadRequest(Uri.parse(widget.link));
  }

  void _initWebviewController() {
    PlatformWebViewControllerCreationParams params;
    if (WebViewPlatform.instance is WebKitWebViewPlatform) {
      params = WebKitWebViewControllerCreationParams(
          allowsInlineMediaPlayback: true,
          mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{});
    } else {
      params = const PlatformWebViewControllerCreationParams();
    }
    _webViewController = WebViewController.fromPlatformCreationParams(params);
    _webViewController
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.transparent)
      ..setNavigationDelegate(
        NavigationDelegate(
            onPageStarted: (url) {
              logger.d("onPageStarted:$url");
              ref.read(webViewLoadProgressProvider.notifier).setProgress(0.0);
            },
            onPageFinished: (url) {
              logger.d("onPageFinished:$url");
              ref.read(webViewLoadProgressProvider.notifier).setProgress(1.0);
            },
            onProgress: (progress) {
              logger.d("onProgress:$progress,${progress.toDouble() / 100.0}");
              ref
                  .read(webViewLoadProgressProvider.notifier)
                  .setProgress(min(progress.toDouble() / 100.0, 1.0));
            },
            onWebResourceError: (e) =>
                logger.d("onWebResourceError${e.description})"),
            onHttpError: (e) => logger.d("onHttpError${e.toString()}"),
            onUrlChange: (url) {
              //刷新是否可以前进后退的状态
              ref.invalidate(webviewCanGoBackProvider(_webViewController));
              ref.invalidate(webviewCanGoForwardProvider(_webViewController));
            }),
      )
      ..addJavaScriptChannel(
        'Toaster',
        onMessageReceived: (JavaScriptMessage message) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message.message)),
          );
        },
      );

    if (_webViewController.platform is AndroidWebViewController) {
      AndroidWebViewController.enableDebugging(true);
      (_webViewController.platform as AndroidWebViewController)
          .setMediaPlaybackRequiresUserGesture(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: _getAppBar(context, widget.title ?? ""),
        body: SafeArea(
          child: Stack(
            children: [
              WebViewWidget(
                controller: _webViewController,
              ),
              //需要放在数组后边,否则在webview显示出来后,就会被挡住,数组前边的在下层
              Consumer(
                builder: (context, ref, child) {
                  double progress = ref.watch(webViewLoadProgressProvider);
                  if (progress < 1) {
                    return LinearProgressIndicator(
                      value: progress,
                    );
                  } else {
                    return const SizedBox();
                  }
                },
              ),
            ],
          ),
        ));
  }

  AppBar _getAppBar(BuildContext context, String title) {
    return AppBar(
      title: Text(
        title,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.titleSmall,
      ),
      actions: [
        _getBackForwardButton(
            Icons.arrow_back,
            webviewCanGoBackProvider(_webViewController),
            () => _webViewController.goBack()),
        _getBackForwardButton(
            Icons.arrow_forward,
            webviewCanGoForwardProvider(_webViewController),
            () => _webViewController.goForward()),
        _getMenuButton()
      ],
    );
  }

  //获取前进后退按钮
  Widget _getBackForwardButton(IconData icon,
      ProviderBase<AsyncValue<bool>> provider, void Function() onPressed) {
    return Consumer(
      builder: (context, ref, child) {
        bool? bo = ref.watch(provider).valueOrNull;
        return IconButton(
            onPressed: (bo ?? false) ? onPressed : null, icon: Icon(icon));
      },
    );
  }

  //获取菜单按钮
  Widget _getMenuButton() {
    return PopupMenuButton(itemBuilder: (ctx) {
      return [
        //刷新
        PopupMenuItem<Never>(
          child: Text(getS().refresh),
          onTap: () => _webViewController.reload(),
        ),
        const PopupMenuDivider(),
        //浏览器中打开
        PopupMenuItem<Never>(
          child: Text(getS().openInBrowser),
          onTap: () async {
            String? url = await _webViewController.currentUrl();
            if (url.isNullOrEmpty) {
              return;
            }
            launchInBrowser(Uri.parse(url!));
          },
        ),
      ];
    });
  }
}

//加载进度
@riverpod
class WebViewLoadProgress extends _$WebViewLoadProgress {
  double _progress = 0;

  @override
  double build() {
    return _progress;
  }

  void setProgress(double progress) {
    _progress = progress;
    ref.invalidateSelf();
  }
}

//是否可以前进
@riverpod
class WebviewCanGoBack extends _$WebviewCanGoBack {
  @override
  FutureOr<bool> build(WebViewController controller) async {
    return controller.canGoBack();
  }
}

//是否可以后退
@riverpod
class WebviewCanGoForward extends _$WebviewCanGoForward {
  @override
  FutureOr<bool> build(WebViewController controller) async {
    return controller.canGoForward();
  }
}
