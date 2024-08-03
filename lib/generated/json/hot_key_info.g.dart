import 'package:wan_flutter/generated/json/base/json_convert_content.dart';
import 'package:wan_flutter/entity/hot_key_info.dart';

HotKeyInfo $HotKeyInfoFromJson(Map<String, dynamic> json) {
  final HotKeyInfo hotKeyInfo = HotKeyInfo();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    hotKeyInfo.id = id;
  }
  final String? link = jsonConvert.convert<String>(json['link']);
  if (link != null) {
    hotKeyInfo.link = link;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    hotKeyInfo.name = name;
  }
  final int? order = jsonConvert.convert<int>(json['order']);
  if (order != null) {
    hotKeyInfo.order = order;
  }
  final int? visible = jsonConvert.convert<int>(json['visible']);
  if (visible != null) {
    hotKeyInfo.visible = visible;
  }
  return hotKeyInfo;
}

Map<String, dynamic> $HotKeyInfoToJson(HotKeyInfo entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['link'] = entity.link;
  data['name'] = entity.name;
  data['order'] = entity.order;
  data['visible'] = entity.visible;
  return data;
}

extension HotKeyInfoExtension on HotKeyInfo {
  HotKeyInfo copyWith({
    int? id,
    String? link,
    String? name,
    int? order,
    int? visible,
  }) {
    return HotKeyInfo()
      ..id = id ?? this.id
      ..link = link ?? this.link
      ..name = name ?? this.name
      ..order = order ?? this.order
      ..visible = visible ?? this.visible;
  }
}