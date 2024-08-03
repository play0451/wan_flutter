import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wan_flutter/entity/login_info.dart';
import 'package:wan_flutter/entity/ui/article_list_item_data.dart';
import 'package:wan_flutter/view_model/common_view_model.dart';

import '../global.dart';
import '../network/api_response.dart';
import '../network/http.dart';
import '../network/urls.dart';
import '../utils/funcs.dart';

part 'article_list_item_widget_view_model.g.dart';

@riverpod
class ArticleListItemWidgetViewModel extends _$ArticleListItemWidgetViewModel {
  @override
  ArticleListItemData? build(ArticleListItemData? item) {
    return item;
  }

  ///收藏,取消收藏
  void collect(bool isCollect) async {
    if (item == null) {
      return;
    }
    AsyncValue<LoginInfo?> value = ref.read(loginInfoViewModelProvider);
    if (value.valueOrNull == null) {
      showToast(getS().pleaseLogin);
      return;
    }
    bool isSuccess = false;
    try {
      ApiResponse<dynamic> response = await Http.instance.post(
          isCollect ? Urls.collect(item!.id) : Urls.uncollectByHome(item!.id));
      isSuccess = response.isSuccess;
    } catch (e) {
      isSuccess = false;
    }
    if (isSuccess) {
      showToast(isCollect ? getS().collectSuccess : getS().uncollectSuccess);
      item!.isCollect = isCollect;
      ref.notifyListeners();
    } else {
      showToast(isCollect ? getS().collectFailed : getS().uncollectFailed);
    }
  }
}
