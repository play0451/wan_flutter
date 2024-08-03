import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:wan_flutter/entity/login_info.dart';
import 'package:wan_flutter/utils/exts.dart';

class SpUtil {
  static const String keyCookies = "cookies";
  static const String keySearchHistories = "searchHistroies";
  static const String keyLoginInfo = "loginInfo";

  static Future<SharedPreferences> _getInstance() {
    return SharedPreferences.getInstance();
  }

  static Future<bool> contains(String key) async {
    SharedPreferences sp = await _getInstance();
    return sp.containsKey(key) ?? false;
  }

  static Future<bool> remove(String key) async {
    SharedPreferences sp = await _getInstance();
    return sp.remove(key) ?? false;
  }

  static Future<bool> setInt(String key, int value) async {
    SharedPreferences sp = await _getInstance();
    return sp.setInt(key, value) ?? false;
  }

  static Future<bool> setDouble(String key, double value) async {
    SharedPreferences sp = await _getInstance();
    return sp.setDouble(key, value) ?? false;
  }

  static Future<bool> setBool(String key, bool value) async {
    SharedPreferences sp = await _getInstance();
    return sp.setBool(key, value) ?? false;
  }

  static Future<bool> setString(String key, String value) async {
    SharedPreferences sp = await _getInstance();
    return sp.setString(key, value) ?? false;
  }

  static Future<bool> setStringList(String key, List<String> value) async {
    SharedPreferences sp = await _getInstance();
    return sp.setStringList(key, value) ?? false;
  }

  static Future<int> getInt(String key, {int defValue = 0}) async {
    SharedPreferences sp = await _getInstance();
    return sp.getInt(key) ?? defValue;
  }

  static Future<double> getDouble(String key, {double defValue = 0.0}) async {
    SharedPreferences sp = await _getInstance();
    return sp.getDouble(key) ?? defValue;
  }

  static Future<bool> getBool(String key, {bool defValue = false}) async {
    SharedPreferences sp = await _getInstance();
    return sp.getBool(key) ?? defValue;
  }

  static Future<String> getString(String key, {String defValue = ""}) async {
    SharedPreferences sp = await _getInstance();
    return sp.getString(key) ?? defValue;
  }

  static Future<List<String>> getStringList(String key) async {
    SharedPreferences sp = await _getInstance();
    return sp.getStringList(key) ?? [];
  }

  static Future<bool> setLoginInfo(LoginInfo info) async {
    SharedPreferences sp = await _getInstance();
    String str = info.toString();
    return sp.setString(keyLoginInfo, str);
  }

  static Future<LoginInfo?> getLoginInfo() async {
    SharedPreferences sp = await _getInstance();
    String? str = sp.getString(keyLoginInfo);
    if (str.isNullOrEmpty) {
      return null;
    }
    try {
      Map<String, dynamic> map = jsonDecode(str!);
      return LoginInfo.fromJson(map);
    } catch (e) {
      return null;
    }
  }

  static Future<bool> removeLoginInfo() async {
    SharedPreferences sp = await _getInstance();
    return sp.remove(keyLoginInfo);
  }
}
