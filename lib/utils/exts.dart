import 'package:easy_refresh/easy_refresh.dart';
import 'package:wan_flutter/entity/article_info.dart';
import 'package:wan_flutter/entity/ui/article_list_item_data.dart';

import '../entity/banner_info.dart';
import '../pages/home/home_list_item.dart';

extension MapExt<K, V> on Map<K, V> {
  T? getCheck<T>(K? key) {
    if (key == null || !containsKey(key)) {
      return null;
    }
    var value = this[key];
    if (value is! T) {
      return null;
    }
    return value as T?;
  }
}

extension StringExt on String? {
  bool get isNullOrEmpty {
    return this == null || this!.isEmpty;
  }
}

extension ListExt<T> on List<T>? {
  bool get isNullOrEmpty {
    return this == null || this!.isEmpty;
  }
}

extension EasyRefreshControllerExt on EasyRefreshController {
  ///开始
  ///
  /// [isRefresh] 是否是刷新
  ///
  /// [isInitLoading] 是否初始化loading
  void start(bool isRefresh, [bool isInitLoading = false]) {
    if (isInitLoading) {
      resetHeader();
      resetFooter();
    } else if (isRefresh) {
      resetFooter();
    }
  }

  ///结束成功
  ///
  /// [isRefresh] 是否是刷新
  ///
  /// [hasMore] 是否有更多数据
  void finishSuccess(bool isRefresh, bool hasMore) {
    if (isRefresh) {
      finishRefresh(IndicatorResult.success);
    } else {
      finishLoad(hasMore ? IndicatorResult.success : IndicatorResult.noMore);
    }
  }

  ///结束失败
  ///
  /// [isRefresh] 是否是刷新
  void finishFail(bool isRefresh) {
    if (isRefresh) {
      finishRefresh(IndicatorResult.fail);
    } else {
      finishLoad(IndicatorResult.fail);
    }
  }
}

///banner列表转主页列表条目
extension BannerListToHomeListItem on List<BannerInfo> {
  HomeListItem toHomeListItem() {
    return HomeListItem.banner(map((e) => e.toArticleListItemData()).toList());
  }
}

///文章列表转主页列表条目集合
///
/// [isTop] 是否是置顶文章
extension ArticleListToHomeListItems on List<ArticleInfo?> {
  List<HomeListItem> toHomeListItems({bool isTop = false}) {
    return List.of(where((e) => e != null)
        .map((e) => HomeListItem.item(e!.toArticleListItemData(isTop: isTop)))
        .toList());
  }
}
