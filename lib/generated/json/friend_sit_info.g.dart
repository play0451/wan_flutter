import 'package:wan_flutter/generated/json/base/json_convert_content.dart';
import 'package:wan_flutter/entity/friend_sit_info.dart';

FriendSitInfo $FriendSitInfoFromJson(Map<String, dynamic> json) {
  final FriendSitInfo friendSitInfo = FriendSitInfo();
  final String? category = jsonConvert.convert<String>(json['category']);
  if (category != null) {
    friendSitInfo.category = category;
  }
  final String? icon = jsonConvert.convert<String>(json['icon']);
  if (icon != null) {
    friendSitInfo.icon = icon;
  }
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    friendSitInfo.id = id;
  }
  final String? link = jsonConvert.convert<String>(json['link']);
  if (link != null) {
    friendSitInfo.link = link;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    friendSitInfo.name = name;
  }
  final int? order = jsonConvert.convert<int>(json['order']);
  if (order != null) {
    friendSitInfo.order = order;
  }
  final int? visible = jsonConvert.convert<int>(json['visible']);
  if (visible != null) {
    friendSitInfo.visible = visible;
  }
  return friendSitInfo;
}

Map<String, dynamic> $FriendSitInfoToJson(FriendSitInfo entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['category'] = entity.category;
  data['icon'] = entity.icon;
  data['id'] = entity.id;
  data['link'] = entity.link;
  data['name'] = entity.name;
  data['order'] = entity.order;
  data['visible'] = entity.visible;
  return data;
}

extension FriendSitInfoExtension on FriendSitInfo {
  FriendSitInfo copyWith({
    String? category,
    String? icon,
    int? id,
    String? link,
    String? name,
    int? order,
    int? visible,
  }) {
    return FriendSitInfo()
      ..category = category ?? this.category
      ..icon = icon ?? this.icon
      ..id = id ?? this.id
      ..link = link ?? this.link
      ..name = name ?? this.name
      ..order = order ?? this.order
      ..visible = visible ?? this.visible;
  }
}