import 'package:wan_flutter/generated/json/base/json_field.dart';
import 'dart:convert';

import 'package:wan_flutter/generated/json/login_info.g.dart';

@JsonSerializable()
class LoginInfo {
	late bool admin;
	late List<dynamic> chapterTops;
	late int coinCount;
	late List<int> collectIds;
	late String email;
	late String icon;
	late int id;
	late String nickname;
	late String password;
	late String publicName;
	late String token;
	late int type;
	late String username;

	LoginInfo();

	factory LoginInfo.fromJson(Map<String, dynamic> json) => $LoginInfoFromJson(json);

	Map<String, dynamic> toJson() => $LoginInfoToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}