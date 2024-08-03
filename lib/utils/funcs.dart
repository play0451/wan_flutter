import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

void gotoWebview(BuildContext context, String title, String link) {
  Map<String, String> params = {"title": title, "link": link};
  //webview需要用push,因为在哪个层级都可以跳转到webview
  context.pushNamed("webview", queryParameters: params);
}

void gotoSearch(BuildContext context, {String? searchContent}) {
  Map<String, String> params = {"initContent": searchContent ?? ""};
  //go与push的区别
  //go是指跳转到当前路由下的子路由,可以通过pop方法返回当前路由
  //如果目标路由与当前路由配置处于同一级,那么就会用目标路由替换掉当前路由
  //无法使用pop方法返回,如果没有可返回的上级路由就会报错
  //push与原生方法一致,直接向导航返回栈里添加页面,可以通过pop返回
  //传递参数时,如果有参数可能为空,应当使用queryParameters方式传递
  //如果使用pathParameters会出现找不到路由的问题
  context.goNamed("search", queryParameters: params);
}

void showToast(String text, {Duration duration = const Duration(seconds: 3)}) {
  BotToast.showText(text: text, duration: duration);
}

void gotoLogin(BuildContext context) {
  context.goNamed("login");
}

Future<bool> launchInBrowser(Uri url) async {
  bool canLaunch = await canLaunchUrl(url);
  if (!canLaunch) {
    return false;
  }
  return launchUrl(url, mode: LaunchMode.externalApplication);
}
