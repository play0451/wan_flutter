import 'package:wan_flutter/generated/json/base/json_field.dart';
import 'package:wan_flutter/generated/json/banner_info.g.dart';
import 'dart:convert';
export 'package:wan_flutter/generated/json/banner_info.g.dart';

@JsonSerializable()
class BannerInfo {
	late String desc;
	late int id;
	late String imagePath;
	late int isVisible;
	late int order;
	late String title;
	late int type;
	late String url;

	BannerInfo();

	factory BannerInfo.fromJson(Map<String, dynamic> json) => $BannerInfoFromJson(json);

	Map<String, dynamic> toJson() => $BannerInfoToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}