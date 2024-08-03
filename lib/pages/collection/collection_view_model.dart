import 'package:dio/dio.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wan_flutter/entity/collected_article_info.dart';
import 'package:wan_flutter/entity/ui/article_list_item_data.dart';
import 'package:wan_flutter/global.dart';
import 'package:wan_flutter/network/api_exception.dart';
import 'package:wan_flutter/network/api_response.dart';
import 'package:wan_flutter/network/http.dart';
import 'package:wan_flutter/network/urls.dart';
import 'package:wan_flutter/utils/exts.dart';
import 'package:wan_flutter/utils/funcs.dart';

part 'collection_view_model.g.dart';

@riverpod
class CollectionViewModel extends _$CollectionViewModel {
  final List<ArticleListItemData> _itemList = [];

  int _pageIndex = 0;

  @override
  FutureOr<List<ArticleListItemData>> build() async {
    return _initList();
  }

  Future<List<ArticleListItemData>> _initList() async {
    state = const AsyncValue.loading();
    PageInfo<CollectedArticleInfo>? pageInfo = await _request(0);
    if (pageInfo == null || pageInfo.isEmpty) {
      return _itemList;
    }
    _itemList.addAll(pageInfo.list.toItemDatas());
    return _itemList;
  }

  Future<PageInfo<CollectedArticleInfo>?> _request(int pageIndex) async {
    ApiResponse<PageInfo<CollectedArticleInfo>> response =
        await Http.instance.getPage(Urls.collectedArticleList(pageIndex));
    return response.data;
  }

  void loadList(bool isRefresh) async {
    EasyRefreshController controller =
        ref.read(collectionPageRefreshControllerProvider);
    controller.start(isRefresh);
    if (isRefresh) {
      _pageIndex = 0;
      _itemList.clear();
    } else {
      _pageIndex++;
    }
    try {
      PageInfo<CollectedArticleInfo>? pageInfo = await _request(_pageIndex);
      _itemList.addAll(pageInfo?.list.toItemDatas() ?? []);
      state = AsyncValue.data(List.of(_itemList));
      bool hasMore = pageInfo != null && pageInfo.hasMore;
      controller.finishSuccess(isRefresh, hasMore);
    } catch (e) {
      ApiException exception = ApiException.from(e);
      state = AsyncValue.error(e, StackTrace.current);
      controller.finishFail(isRefresh);
    }
  }

  ///取消收藏
  void uncollect(int id, int originId) async {
    try {
      FormData data = FormData.fromMap({"originId": originId});
      ApiResponse<dynamic> response = await Http.instance
          .post(Urls.uncollectMyCollectedArticle(id), data: data);
      if (response.isSuccess) {
        _itemList.removeWhere((e) => e.id == id);
        state = AsyncValue.data(List.of(_itemList));
        showToast(getS().uncollectSuccess);
      } else {
        showToast(response.msg);
      }
    } catch (e) {
      ApiException ex = ApiException.from(e);
      if (ex.message != null) {
        showToast(ex.message!);
      }
    }
  }
}

extension _CollectedsToItemDatas on List<CollectedArticleInfo?> {
  List<ArticleListItemData> toItemDatas() {
    if (isEmpty) {
      return [];
    }
    return where((e) => e != null)
        .map((e) => e!.toArticleListItemData())
        .toList();
  }
}

@riverpod
EasyRefreshController collectionPageRefreshController(
    CollectionPageRefreshControllerRef ref) {
  return EasyRefreshController(
      controlFinishRefresh: true, controlFinishLoad: true);
}
