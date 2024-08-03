import 'package:wan_flutter/generated/json/base/json_field.dart';
import 'package:wan_flutter/generated/json/category_info.g.dart';
import 'dart:convert';
export 'package:wan_flutter/generated/json/category_info.g.dart';

@JsonSerializable()
class CategoryInfo {
	late List<dynamic> articleList;
	late String author;
	late List<CategoryInfo> children;
	late int courseId;
	late String cover;
	late String desc;
	late int id;
	late String lisense;
	late String lisenseLink;
	late String name;
	late int order;
	late int parentChapterId;
	late int type;
	late bool userControlSetTop;
	late int visible;

	CategoryInfo();

	factory CategoryInfo.fromJson(Map<String, dynamic> json) => $CategoryInfoFromJson(json);

	Map<String, dynamic> toJson() => $CategoryInfoToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}