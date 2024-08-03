import 'dart:ui';

import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wan_flutter/entity/category_info.dart';
import 'package:wan_flutter/entity/login_info.dart';
import 'package:wan_flutter/pages/collection/collection_page.dart';
import 'package:wan_flutter/pages/lab/lab_audio_player_page.dart';
import 'package:wan_flutter/pages/lab/lab_camera2_page.dart';
import 'package:wan_flutter/pages/lab/lab_camera_page.dart';
import 'package:wan_flutter/pages/lab/lab_page.dart';
import 'package:wan_flutter/pages/lab/lab_qr_code_page.dart';
import 'package:wan_flutter/pages/lab/lab_qr_scan_page.dart';
import 'package:wan_flutter/pages/lab/lab_video_player_page.dart';
import 'package:wan_flutter/pages/login/login_page.dart';
import 'package:wan_flutter/pages/main/main_page.dart';
import 'package:wan_flutter/pages/search/search_page.dart';
import 'package:wan_flutter/pages/shceme/scheme_tab_page.dart';
import 'package:wan_flutter/pages/web/webview_page.dart';
import 'package:wan_flutter/view_model/common_view_model.dart';
import 'generated/l10n.dart';
import 'global.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:go_router/go_router.dart';

/// 设计尺寸
Size get designSize {
  final FlutterView firstView =
      WidgetsBinding.instance.platformDispatcher.views.first;
  //逻辑短边
  final double shortSide =
      firstView.physicalSize.shortestSide / firstView.devicePixelRatio;
  //逻辑长边
  final double longSide =
      firstView.physicalSize.longestSide / firstView.devicePixelRatio;
  //缩放比,设计尺寸越小元素越大
  const double factor = 0.95;
  //缩放后的短边和长边
  return Size(shortSide * factor, longSide * factor);
}

void main() {
  EasyRefresh.defaultHeaderBuilder = () {
    return ClassicHeader(
        dragText: "下拉刷新",
        armedText: "松开刷新",
        readyText: "刷新中...",
        processedText: "已刷新",
        processingText: "完成刷新中",
        noMoreText: "没有更多了",
        failedText: "刷新失败",
        messageBuilder: (ctx, state, str, date) {
          return Text("最近更新:${date.hour}:${date.minute}");
        });
  };
  EasyRefresh.defaultFooterBuilder = () {
    return ClassicFooter(
        dragText: "上拉加载",
        armedText: "松开加载",
        readyText: "加载中",
        processedText: "加载完毕",
        processingText: "完成加载中",
        noMoreText: "没有更多了",
        failedText: "加载失败",
        messageBuilder: (ctx, state, str, date) {
          return Text("最近更新:${date.hour}:${date.minute}");
        });
  };
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void initState() {
    super.initState();
    //ref.listenManual(loginInfoViewModelProvider, (_,value){});
  }

  @override
  Widget build(BuildContext context) {
    final botToastBuilder = BotToastInit();

    GoRouter router = _makeRouter();

    //此时不能使用屏幕适配工具的扩展方法,否则会报错,因为还没初始化完毕
    return ScreenUtilInit(
      designSize: designSize,
      child: MaterialApp.router(
        title: "Wan flutter",
        routerConfig: router,
        //国际化支持
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate
        ],
        supportedLocales: S.delegate.supportedLocales,
        builder: (ctx, child) {
          //child=doSomething(ctx,child);
          child = botToastBuilder(ctx, child);
          return child;
        },
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.redAccent, brightness: Brightness.dark),
            useMaterial3: true),
      ),
    );
  }

  GoRouter _makeRouter() {
    return GoRouter(navigatorKey: navigatorKey, routes: [
      //主页
      GoRoute(
          name: "home",
          path: "/",
          builder: (ctx, state) => const MainPage(),
          routes: [
            //体系tab页
            GoRoute(
                name: "schemeTab",
                path: "schemeTab",
                builder: (ctx, state) {
                  List<CategoryInfo> list =
                      (state.extra != null && state.extra is List<CategoryInfo>)
                          ? (state.extra as List<CategoryInfo>)
                          : [];
                  return SchemeTabPage(itemList: list);
                }),
            //登录
            GoRoute(
                name: "login",
                path: "login",
                builder: (ctx, state) => const LoginPage()),
            //搜索
            GoRoute(
                name: "search",
                path: "search",
                builder: (ctx, state) {
                  String? str =
                      state.uri.queryParameters.containsKey("initContent")
                          ? state.uri.queryParameters["initContent"]
                          : null;
                  return SearchPage(
                    initContent: str,
                  );
                }),
            //网页
            GoRoute(
                name: "webview",
                path: "webview",
                builder: (ctx, state) {
                  Map<String, String> params = state.uri.queryParameters;
                  String? title = params["title"];
                  String? link = params["link"];
                  return WebviewPage(
                    title: title,
                    link: link ?? "",
                  );
                }),
            //收藏
            GoRoute(
                name: "collection",
                path: "collection",
                builder: (ctx, state) => const CollectionPage(),
                //没登录就重定向到登录
                redirect: (ctx, state) {
                  LoginInfo? info =
                      ref.read(loginInfoViewModelProvider).valueOrNull;
                  if (info == null) {
                    //redirect方法的context参数拿不到GoRouter示例,不知道具体原因
                    return navigatorKey.currentState?.context
                        .namedLocation('login');
                  }
                  return null;
                }),
            //实验室
            GoRoute(
                name: "lab",
                path: "lab",
                builder: (ctx, state) => const LabPage(),
                routes: [
                  GoRoute(
                      name: "camera",
                      path: "camera",
                      builder: (ctx, state) => const LabCameraPage()),
                  GoRoute(
                      name: "camera2",
                      path: "camera2",
                      builder: (ctx, state) => const LabCamera2Page()),
                  GoRoute(
                      name: "videoPlayer",
                      path: "videoPlayer",
                      builder: (ctx, state) => const LabVideoPlayerPage()),
                  GoRoute(
                      name: "audioPlayer",
                      path: "audioPlayer",
                      builder: (ctx, state) => const LabAudioPlayerPage()),
                  GoRoute(
                      name: "qrScan",
                      path: "qrScan",
                      builder: (ctx, state) => const LabQrScanPage()),
                  GoRoute(
                      name: "qrCode",
                      path: "qrCode",
                      builder: (ctx, state) => const LabQrCodePage()),
                ]),
          ]),
    ]);
  }
}
