import 'dart:ffi';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wan_flutter/network/api_response.dart';
import 'package:wan_flutter/network/http.dart';
import 'package:wan_flutter/network/urls.dart';
import 'package:wan_flutter/pages/hospot/hotspot_ui_data.dart';

import '../../entity/friend_sit_info.dart';
import '../../entity/hot_key_info.dart';

part 'hotspot_view_model.g.dart';

@riverpod
class HotspotViewModel extends _$HotspotViewModel {
  @override
  FutureOr<HotspotUiData> build() async {
    return _getDatas();
  }

  Future<HotspotUiData> _getDatas() async {
    ApiResponse<List<HotKeyInfo>> hotKeyResponse =
        await Http.instance.get(Urls.hotKey);
    ApiResponse<List<FriendSitInfo>> friendSiteResponse =
        await Http.instance.get(Urls.friendSit);
    return HotspotUiData(
        hotKeyResponse.data ?? [], friendSiteResponse.data ?? []);
  }
}
