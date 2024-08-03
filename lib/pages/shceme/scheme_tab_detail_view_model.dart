import 'package:easy_refresh/easy_refresh.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wan_flutter/entity/article_info.dart';
import 'package:wan_flutter/network/api_exception.dart';
import 'package:wan_flutter/network/api_response.dart';
import 'package:wan_flutter/network/http.dart';
import 'package:wan_flutter/network/urls.dart';
import 'package:wan_flutter/utils/exts.dart';
import 'package:wan_flutter/utils/logger.dart';

part 'scheme_tab_detail_view_model.g.dart';

@riverpod
class SchemeTabDetailViewModel extends _$SchemeTabDetailViewModel {
  int _pageIndex = 0;
  final List<ArticleInfo> _itemList = [];

  @override
  FutureOr<List<ArticleInfo>> build(int parentId) async {
    return _initList();
  }

  Future<List<ArticleInfo>> _initList() async {
    ApiResponse<PageInfo<ArticleInfo>> response = await Http.instance
        .getPage(Urls.categoryArticleList(_pageIndex, parentId));

    if (response.data == null) {
      return [];
    }
    List<ArticleInfo> list = response.data!.list
        .where((info) => info != null)
        .map((info) => info!)
        .toList();
    _itemList.addAll(list);
    return _itemList;
  }

  ///加载数据
  void loadData(bool isRefresh) async {
    EasyRefreshController controller =
        ref.read(schemeTabDetailEasyRefreshControllerProvider(parentId));
    controller.start(isRefresh, false);
    if (isRefresh) {
      _pageIndex = 0;
      _itemList.clear();
    } else {
      _pageIndex++;
    }
    try {
      ApiResponse<PageInfo<ArticleInfo>> response = await Http.instance
          .getPage(Urls.categoryArticleList(_pageIndex, parentId));
      if (response.data != null) {
        _itemList.addAll(response.data!.list
            .where((info) => info != null)
            .map((info) => info!)
            .toList());
      }
      bool hasMore = response.data != null && !response.data!.over;
      state = AsyncValue.data(List.of(_itemList));
      controller.finishSuccess(isRefresh, hasMore);
    } catch (e) {
      ApiException exception = ApiException.from(e);
      state = AsyncValue.error(e, StackTrace.current);
      controller.finishFail(isRefresh);
    }
  }
}

@riverpod
EasyRefreshController schemeTabDetailEasyRefreshController(
    SchemeTabDetailEasyRefreshControllerRef ref, int id) {
  return EasyRefreshController(
      controlFinishRefresh: true, controlFinishLoad: true);
}
