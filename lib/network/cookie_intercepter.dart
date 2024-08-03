import 'dart:io';

import 'package:dio/dio.dart';

import '../utils/sp_util.dart';
import 'urls.dart';

class CookieIntercepter extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    SpUtil.getStringList(SpUtil.keyCookies).then((list) {
      if (list.isNotEmpty) {
        options.headers[HttpHeaders.cookieHeader] = list;
      }
      super.onRequest(options, handler);
    });
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (!response.requestOptions.path.contains(Urls.login)) {
      super.onResponse(response, handler);
      return;
    }
    List<String>? headers = response.headers[HttpHeaders.setCookieHeader];
    if (headers == null || headers.isEmpty) {
      super.onResponse(response, handler);
      return;
    }
    SpUtil.setStringList(SpUtil.keyCookies, headers);
    super.onResponse(response, handler);
  }
}
