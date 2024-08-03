import 'package:wan_flutter/generated/json/base/json_field.dart';
import 'package:wan_flutter/generated/json/collected_article_info.g.dart';
import 'dart:convert';
export 'package:wan_flutter/generated/json/collected_article_info.g.dart';

@JsonSerializable()
class CollectedArticleInfo {
  late String author;
  late int chapterId;
  late String chapterName;
  late int courseId;
  late String desc;
  late String envelopePic;
  late int id;
  late String link;
  late String niceDate;
  late String origin;
  late int originId;
  late int publishTime;
  late String title;
  late int userId;
  late int visible;
  late int zan;

  CollectedArticleInfo();

  factory CollectedArticleInfo.fromJson(Map<String, dynamic> json) =>
      $CollectedArticleInfoFromJson(json);

  Map<String, dynamic> toJson() => $CollectedArticleInfoToJson(this);

  @override
  String toString() {
    return jsonEncode(this);
  }
}
