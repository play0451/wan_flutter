import 'package:easy_refresh/easy_refresh.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wan_flutter/entity/article_info.dart';
import 'package:wan_flutter/entity/banner_info.dart';
import 'package:wan_flutter/network/api_exception.dart';
import 'package:wan_flutter/network/urls.dart';
import 'package:wan_flutter/pages/home/home_list_item.dart';
import 'package:wan_flutter/utils/exts.dart';

import '../../network/api_response.dart';
import '../../network/http.dart';

part 'home_view_model.g.dart';

@riverpod
class HomeViewModel extends _$HomeViewModel {
  final List<HomeListItem> _itemList = [];

  int _pageIndex = 0;

  @override
  FutureOr<List<HomeListItem>> build() async {
    return _initList();
  }

  Future<List<HomeListItem>> _initList() async {
    state = const AsyncValue.loading();
    List<BannerInfo> bannerList = await _getBannerList();
    List<ArticleInfo> topList = await _getTopList();
    PageInfo<ArticleInfo?>? pageInfo = await _getArticleList(0);
    if (bannerList.isNotEmpty) {
      _itemList.add(bannerList.toHomeListItem());
    }
    if (topList.isNotEmpty) {
      _itemList.addAll(topList.toHomeListItems(isTop: true));
    }
    if (pageInfo != null && !pageInfo.isEmpty) {
      _itemList.addAll(pageInfo.list.toHomeListItems());
    }
    return _itemList;
  }

  Future<List<BannerInfo>> _getBannerList() async {
    ApiResponse<List<BannerInfo>> response =
        await Http.instance.get(Urls.bannerList);
    return response.data ?? [];
  }

  ///置顶列表
  Future<List<ArticleInfo>> _getTopList() async {
    ApiResponse<List<ArticleInfo>> response =
        await Http.instance.get(Urls.topList);
    return response.data ?? [];
  }

  ///文章列表
  Future<PageInfo<ArticleInfo?>?> _getArticleList(int pageIndex) async {
    ApiResponse<PageInfo<ArticleInfo>> response =
        await Http.instance.getPage(Urls.articleList(pageIndex));
    return response.data;
  }

  void getItemList(bool isRefresh) async {
    EasyRefreshController controller = ref.read(homeRefreshControllerProvider);
    controller.start(isRefresh);

    try {
      //是否刷新
      if (isRefresh) {
        _pageIndex = 0;
        _itemList.clear();

        //banner
        List<BannerInfo> bannerList = await _getBannerList();
        if (bannerList.isNotEmpty) {
          _itemList.add(bannerList.toHomeListItem());
        }
        //置顶
        List<ArticleInfo> topList = await _getTopList();
        if (topList.isNotEmpty) {
          _itemList.addAll(topList.toHomeListItems(isTop: true));
        }
        //加载更多
      } else {
        _pageIndex++;
      }

      //加载文章列表
      PageInfo<ArticleInfo?>? pageInfo = await _getArticleList(_pageIndex);
      if (pageInfo != null && !pageInfo.isEmpty) {
        _itemList.addAll(pageInfo.list.toHomeListItems());
      }
      state = AsyncValue.data(List.of(_itemList));
      controller.finishSuccess(isRefresh, pageInfo?.hasMore ?? false);
    } catch (e) {
      ApiException exception = ApiException.from(e);
      state = AsyncValue.error(exception, StackTrace.current);
    }
  }
}

@riverpod
EasyRefreshController homeRefreshController(HomeRefreshControllerRef ref) {
  return EasyRefreshController(
      controlFinishLoad: true, controlFinishRefresh: true);
}
