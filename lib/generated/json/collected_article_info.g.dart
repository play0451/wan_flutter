import 'package:wan_flutter/generated/json/base/json_convert_content.dart';
import 'package:wan_flutter/entity/collected_article_info.dart';

CollectedArticleInfo $CollectedArticleInfoFromJson(Map<String, dynamic> json) {
  final CollectedArticleInfo collectedArticleInfo = CollectedArticleInfo();
  final String? author = jsonConvert.convert<String>(json['author']);
  if (author != null) {
    collectedArticleInfo.author = author;
  }
  final int? chapterId = jsonConvert.convert<int>(json['chapterId']);
  if (chapterId != null) {
    collectedArticleInfo.chapterId = chapterId;
  }
  final String? chapterName = jsonConvert.convert<String>(json['chapterName']);
  if (chapterName != null) {
    collectedArticleInfo.chapterName = chapterName;
  }
  final int? courseId = jsonConvert.convert<int>(json['courseId']);
  if (courseId != null) {
    collectedArticleInfo.courseId = courseId;
  }
  final String? desc = jsonConvert.convert<String>(json['desc']);
  if (desc != null) {
    collectedArticleInfo.desc = desc;
  }
  final String? envelopePic = jsonConvert.convert<String>(json['envelopePic']);
  if (envelopePic != null) {
    collectedArticleInfo.envelopePic = envelopePic;
  }
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    collectedArticleInfo.id = id;
  }
  final String? link = jsonConvert.convert<String>(json['link']);
  if (link != null) {
    collectedArticleInfo.link = link;
  }
  final String? niceDate = jsonConvert.convert<String>(json['niceDate']);
  if (niceDate != null) {
    collectedArticleInfo.niceDate = niceDate;
  }
  final String? origin = jsonConvert.convert<String>(json['origin']);
  if (origin != null) {
    collectedArticleInfo.origin = origin;
  }
  final int? originId = jsonConvert.convert<int>(json['originId']);
  if (originId != null) {
    collectedArticleInfo.originId = originId;
  }
  final int? publishTime = jsonConvert.convert<int>(json['publishTime']);
  if (publishTime != null) {
    collectedArticleInfo.publishTime = publishTime;
  }
  final String? title = jsonConvert.convert<String>(json['title']);
  if (title != null) {
    collectedArticleInfo.title = title;
  }
  final int? userId = jsonConvert.convert<int>(json['userId']);
  if (userId != null) {
    collectedArticleInfo.userId = userId;
  }
  final int? visible = jsonConvert.convert<int>(json['visible']);
  if (visible != null) {
    collectedArticleInfo.visible = visible;
  }
  final int? zan = jsonConvert.convert<int>(json['zan']);
  if (zan != null) {
    collectedArticleInfo.zan = zan;
  }
  return collectedArticleInfo;
}

Map<String, dynamic> $CollectedArticleInfoToJson(CollectedArticleInfo entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['author'] = entity.author;
  data['chapterId'] = entity.chapterId;
  data['chapterName'] = entity.chapterName;
  data['courseId'] = entity.courseId;
  data['desc'] = entity.desc;
  data['envelopePic'] = entity.envelopePic;
  data['id'] = entity.id;
  data['link'] = entity.link;
  data['niceDate'] = entity.niceDate;
  data['origin'] = entity.origin;
  data['originId'] = entity.originId;
  data['publishTime'] = entity.publishTime;
  data['title'] = entity.title;
  data['userId'] = entity.userId;
  data['visible'] = entity.visible;
  data['zan'] = entity.zan;
  return data;
}

extension CollectedArticleInfoExtension on CollectedArticleInfo {
  CollectedArticleInfo copyWith({
    String? author,
    int? chapterId,
    String? chapterName,
    int? courseId,
    String? desc,
    String? envelopePic,
    int? id,
    String? link,
    String? niceDate,
    String? origin,
    int? originId,
    int? publishTime,
    String? title,
    int? userId,
    int? visible,
    int? zan,
  }) {
    return CollectedArticleInfo()
      ..author = author ?? this.author
      ..chapterId = chapterId ?? this.chapterId
      ..chapterName = chapterName ?? this.chapterName
      ..courseId = courseId ?? this.courseId
      ..desc = desc ?? this.desc
      ..envelopePic = envelopePic ?? this.envelopePic
      ..id = id ?? this.id
      ..link = link ?? this.link
      ..niceDate = niceDate ?? this.niceDate
      ..origin = origin ?? this.origin
      ..originId = originId ?? this.originId
      ..publishTime = publishTime ?? this.publishTime
      ..title = title ?? this.title
      ..userId = userId ?? this.userId
      ..visible = visible ?? this.visible
      ..zan = zan ?? this.zan;
  }
}