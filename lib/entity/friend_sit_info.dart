import 'package:wan_flutter/generated/json/base/json_field.dart';
import 'package:wan_flutter/generated/json/friend_sit_info.g.dart';
import 'dart:convert';
export 'package:wan_flutter/generated/json/friend_sit_info.g.dart';

@JsonSerializable()
class FriendSitInfo {
	late String category;
	late String icon;
	late int id;
	late String link;
	late String name;
	late int order;
	late int visible;

	FriendSitInfo();

	factory FriendSitInfo.fromJson(Map<String, dynamic> json) => $FriendSitInfoFromJson(json);

	Map<String, dynamic> toJson() => $FriendSitInfoToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}