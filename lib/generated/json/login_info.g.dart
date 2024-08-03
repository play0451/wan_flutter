import 'package:wan_flutter/generated/json/base/json_convert_content.dart';
import 'package:wan_flutter/entity/login_info.dart';

LoginInfo $LoginInfoFromJson(Map<String, dynamic> json) {
  final LoginInfo loginInfo = LoginInfo();
  final bool? admin = jsonConvert.convert<bool>(json['admin']);
  if (admin != null) {
    loginInfo.admin = admin;
  }
  final List<dynamic>? chapterTops = (json['chapterTops'] as List<dynamic>?)
      ?.map(
          (e) => e)
      .toList();
  if (chapterTops != null) {
    loginInfo.chapterTops = chapterTops;
  }
  final int? coinCount = jsonConvert.convert<int>(json['coinCount']);
  if (coinCount != null) {
    loginInfo.coinCount = coinCount;
  }
  final List<int>? collectIds = (json['collectIds'] as List<dynamic>?)?.map(
          (e) => jsonConvert.convert<int>(e) as int).toList();
  if (collectIds != null) {
    loginInfo.collectIds = collectIds;
  }
  final String? email = jsonConvert.convert<String>(json['email']);
  if (email != null) {
    loginInfo.email = email;
  }
  final String? icon = jsonConvert.convert<String>(json['icon']);
  if (icon != null) {
    loginInfo.icon = icon;
  }
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    loginInfo.id = id;
  }
  final String? nickname = jsonConvert.convert<String>(json['nickname']);
  if (nickname != null) {
    loginInfo.nickname = nickname;
  }
  final String? password = jsonConvert.convert<String>(json['password']);
  if (password != null) {
    loginInfo.password = password;
  }
  final String? publicName = jsonConvert.convert<String>(json['publicName']);
  if (publicName != null) {
    loginInfo.publicName = publicName;
  }
  final String? token = jsonConvert.convert<String>(json['token']);
  if (token != null) {
    loginInfo.token = token;
  }
  final int? type = jsonConvert.convert<int>(json['type']);
  if (type != null) {
    loginInfo.type = type;
  }
  final String? username = jsonConvert.convert<String>(json['username']);
  if (username != null) {
    loginInfo.username = username;
  }
  return loginInfo;
}

Map<String, dynamic> $LoginInfoToJson(LoginInfo entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['admin'] = entity.admin;
  data['chapterTops'] = entity.chapterTops;
  data['coinCount'] = entity.coinCount;
  data['collectIds'] = entity.collectIds;
  data['email'] = entity.email;
  data['icon'] = entity.icon;
  data['id'] = entity.id;
  data['nickname'] = entity.nickname;
  data['password'] = entity.password;
  data['publicName'] = entity.publicName;
  data['token'] = entity.token;
  data['type'] = entity.type;
  data['username'] = entity.username;
  return data;
}

extension LoginInfoExtension on LoginInfo {
  LoginInfo copyWith({
    bool? admin,
    List<dynamic>? chapterTops,
    int? coinCount,
    List<int>? collectIds,
    String? email,
    String? icon,
    int? id,
    String? nickname,
    String? password,
    String? publicName,
    String? token,
    int? type,
    String? username,
  }) {
    return LoginInfo()
      ..admin = admin ?? this.admin
      ..chapterTops = chapterTops ?? this.chapterTops
      ..coinCount = coinCount ?? this.coinCount
      ..collectIds = collectIds ?? this.collectIds
      ..email = email ?? this.email
      ..icon = icon ?? this.icon
      ..id = id ?? this.id
      ..nickname = nickname ?? this.nickname
      ..password = password ?? this.password
      ..publicName = publicName ?? this.publicName
      ..token = token ?? this.token
      ..type = type ?? this.type
      ..username = username ?? this.username;
  }
}