import 'package:wan_flutter/generated/json/base/json_field.dart';
import 'package:wan_flutter/generated/json/hot_key_info.g.dart';
import 'dart:convert';
export 'package:wan_flutter/generated/json/hot_key_info.g.dart';

@JsonSerializable()
class HotKeyInfo {
	late int id;
	late String link;
	late String name;
	late int order;
	late int visible;

	HotKeyInfo();

	factory HotKeyInfo.fromJson(Map<String, dynamic> json) => $HotKeyInfoFromJson(json);

	Map<String, dynamic> toJson() => $HotKeyInfoToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}