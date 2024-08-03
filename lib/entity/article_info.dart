import 'package:wan_flutter/generated/json/base/json_field.dart';
import 'dart:convert';

import '../generated/json/article_info.g.dart';

@JsonSerializable()
class ArticleInfo {
  late bool adminAdd;
  late String apkLink;
  late int audit;
  late String author;
  late bool canEdit;
  late int chapterId;
  late String chapterName;
  late bool collect;
  late int courseId;
  late String desc;
  late String descMd;
  late String envelopePic;
  late bool fresh;
  late String host;
  late int id;
  late bool isAdminAdd;
  late String link;
  late String niceDate;
  late String niceShareDate;
  late String origin;
  late String prefix;
  late String projectLink;
  late int publishTime;
  late int realSuperChapterId;
  late int selfVisible;
  late int shareDate;
  late String shareUser;
  late int superChapterId;
  late String superChapterName;
  late List<ArticleInfoTags> tags;
  late String title;
  late int type;
  late int userId;
  late int visible;
  late int zan;

  bool isTop = false;

  ArticleInfo();

  factory ArticleInfo.fromJson(Map<String, dynamic> json) =>
      $ArticleInfoFromJson(json);

  Map<String, dynamic> toJson() => $ArticleInfoToJson(this);

  @override
  String toString() {
    return jsonEncode(this);
  }
}

@JsonSerializable()
class ArticleInfoTags {
  late String name;
  late String url;

  ArticleInfoTags();

  factory ArticleInfoTags.fromJson(Map<String, dynamic> json) =>
      $ArticleInfoTagsFromJson(json);

  Map<String, dynamic> toJson() => $ArticleInfoTagsToJson(this);

  @override
  String toString() {
    return jsonEncode(this);
  }
}
