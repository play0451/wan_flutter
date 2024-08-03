import 'package:flutter/foundation.dart';
import 'package:wan_flutter/utils/exts.dart';

import '../generated/json/base/json_convert_content.dart';
import '../utils/logger.dart';

///网络请求响应
class ApiResponse<T> {
  T? data;
  int code = 0;
  String msg = "";

  ApiResponse({this.data, this.code = -1, this.msg = ""});

  ///解析数据
  static ApiResponse<T> fromJson<T>(Map<String, dynamic> json) {
    ApiResponse<T> response = ApiResponse();
    if (json.containsKey("data") && json["data"] != null) {
      response.data = JsonConvert.fromJsonAsT(json["data"]);
    }
    response.code = json.getCheck("errorCode") ?? -1;
    response.msg = json.getCheck("errorMsg") ?? "";
    return response;
  }

  ///异步解析数据
  static Future<ApiResponse<T>> fromJsonAsync<T>(Map<String, dynamic> json) async {
    return compute((m) => ApiResponse.fromJson(m), json);
  }

  ///解析分页数据
  static ApiResponse<PageInfo<T>> fromPageJson<T>(Map<String, dynamic> json)  {
    ApiResponse<PageInfo<T>> response = ApiResponse();
    if (json.containsKey("data") && json["data"] != null) {
      response.data = PageInfo<T>.fromJson(json["data"]);
    }
    response.code = json.getCheck("errorCode") ?? -1;
    response.msg = json.getCheck("errorMsg") ?? "";
    return response;
  }

  ///异步解析分页数据
  static Future<ApiResponse<PageInfo<T>>> fromPageJsonAsync<T>(
      Map<String, dynamic> json) {
    return compute((m) => ApiResponse.fromPageJson(m), json);
  }

  bool get isSuccess => code == 0;
}

///分页数据
class PageInfo<T> {
  List<T?> list;
  int curPage = 0;
  int offset = 0;
  bool over = false;
  int pageCount = 0;
  int size = 0;
  int total = 0;

  PageInfo(
      {required this.list,
      this.curPage = 0,
      this.offset = 0,
      this.over = false,
      this.pageCount = 0,
      this.size = 0,
      this.total = 0});

  PageInfo.fromJson(Map<String, dynamic> json)
      : list = List.empty(growable: true) {
    curPage = json.getCheck("curPage") ?? 0;
    offset = json.getCheck("offset") ?? 0;
    over = json.getCheck("over") ?? false;
    pageCount = json.getCheck("pageCount") ?? 0;
    size = json.getCheck("size") ?? 0;
    total = json.getCheck("total") ?? 0;
    if (json.containsKey("datas") &&
        json["datas"] != null &&
        json["datas"] is List<dynamic>) {
      try {
        List<dynamic> datas = json["datas"];
        for (int i = 0; i < datas.length; i++) {
          //这里因为fromJsonAsT的返回类型是可空的,所以定义变量时必须也是可空的
          //否则传到方法里就会变成dynamic类型的
          T? t = JsonConvert.fromJsonAsT(datas[i]);
          list.add(t);
        }
      } catch (e) {
        logger.e(e);
      }
    }
  }

  bool get isEmpty => list.isEmpty;

  bool get hasMore => !over;
}

///网络分页请求响应
class ApiPageResponse<T> extends ApiResponse<PageInfo<T>> {
  ApiPageResponse({super.data, super.code = -1, super.msg = ""});

  ApiPageResponse.fromJson(Map<String, dynamic> json) {
    if (json.containsKey("data") && json["data"] != null) {
      data = PageInfo<T>.fromJson(json["data"]);
    }
    code = json.getCheck("errorCode") ?? -1;
    msg = json.getCheck("errorMsg") ?? "";
  }
}

///Http请求结果
class HttpResult<T> {
  T? data;
  bool isSuccess;
  int errorCode;
  String? errorMsg;
  Exception? error;

  HttpResult({
    this.data,
    required this.isSuccess,
    this.errorCode = 0,
    this.errorMsg,
    this.error,
  });

  HttpResult.fromApiResponse(ApiResponse<T> response)
      : isSuccess = false,
        errorCode = -1 {
    isSuccess = response.isSuccess;
    data = response.data;
    errorCode = response.code;
    errorMsg = response.msg;
    if (!isSuccess) {
      error = Exception(errorMsg);
    }
  }

  HttpResult.error(this.errorCode, {this.errorMsg}) : isSuccess = false {
    error = Exception(errorMsg);
  }

  HttpResult.exception(Exception? ex, {this.errorCode = -1, this.errorMsg})
      : isSuccess = false {
    error = ex;
  }

  ///使用[try-catch]执行异步方法,当出现[Exception]时返回[HttpResult.exception]结果
  static Future<HttpResult<R>> tryRun<R>(
      Future<HttpResult<R>> Function() run) async {
    try {
      return await run();
    } on Exception catch (e) {
      return HttpResult<R>.exception(e);
    }
  }
}
