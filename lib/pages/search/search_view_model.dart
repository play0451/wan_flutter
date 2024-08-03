import 'package:dio/dio.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wan_flutter/entity/article_info.dart';
import 'package:wan_flutter/network/api_exception.dart';
import 'package:wan_flutter/network/api_response.dart';
import 'package:wan_flutter/network/http.dart';
import 'package:wan_flutter/network/urls.dart';
import 'package:wan_flutter/pages/search/search_result_data.dart';
import 'package:wan_flutter/utils/exts.dart';
import 'package:wan_flutter/utils/sp_util.dart';

part 'search_view_model.g.dart';

@riverpod
class SearchResultDataViewModel extends _$SearchResultDataViewModel {
  String _searchContent = "";
  final List<ArticleInfo?> _articleList = [];
  int _articlePageIndex = 0;

  @override
  FutureOr<SearchResultData> build() async {
    TextEditingController controller =
        ref.read(searchTextEdingControllerProvider);
    if (controller.text.isEmpty) {
      List<String> list = await _loadHistories();
      return SearchResultData.histories(list);
    } else {
      _searchContent = controller.text;
      _addSearchHistory(_searchContent);
      PageInfo<ArticleInfo>? page = await _request(0);
      if (page != null) {
        _articleList.addAll(page.list);
      }
      return SearchResultData.articles(_articleList);
    }
  }

  ///读取搜索历史列表
  Future<List<String>> _loadHistories() async {
    return await SpUtil.getStringList(SpUtil.keySearchHistories);
  }

  ///请求搜索结果
  Future<PageInfo<ArticleInfo>?> _request(int pageIndex) async {
    FormData formData = FormData.fromMap({"k": _searchContent});
    ApiResponse<PageInfo<ArticleInfo>> response = await Http.instance
        .postPage(Urls.searchList(pageIndex), data: formData);
    return response.data;
  }

  ///搜索
  void search(String content) {
    if (content.isEmpty) {
      return;
    }
    _searchContent = content;
    _addSearchHistory(_searchContent);
    state = const AsyncValue.loading();
    loadSearchList(true);
  }

  ///加载搜索列表
  void loadSearchList(bool isRefresh) async {
    if (_searchContent.isEmpty) {
      return;
    }
    EasyRefreshController controller =
        ref.read(searchRefreshControllerProvider);
    controller.start(isRefresh, false);

    if (isRefresh) {
      _articlePageIndex = 0;
      _articleList.clear();
    } else {
      _articlePageIndex++;
    }
    try {
      PageInfo<ArticleInfo>? page = await _request(_articlePageIndex);
      if (page != null) {
        _articleList.addAll(page.list);
      }
      state = AsyncValue.data(SearchResultData.articles(_articleList));
      controller.finishSuccess(isRefresh, page?.hasMore ?? false);
    } catch (e) {
      state = AsyncValue.error(ApiException.from(e), StackTrace.current);
      controller.finishFail(isRefresh);
    }
  }

  ///添加搜索历史
  void _addSearchHistory(String str) async {
    if (str.isEmpty) {
      return;
    }
    List<String> list = await _loadHistories();
    if (list.isEmpty || !list.any((s) => s == str)) {
      list.add(str);
    }
    SpUtil.setStringList(SpUtil.keySearchHistories, list);
  }

  ///清空搜索记录
  void clearHistories() async {
    await SpUtil.setStringList(SpUtil.keySearchHistories, []);
    ref.invalidateSelf();
  }
}

@riverpod
TextEditingController searchTextEdingController(
    SearchTextEdingControllerRef ref) {
  return TextEditingController();
}

@riverpod
EasyRefreshController searchRefreshController(SearchRefreshControllerRef ref) {
  return EasyRefreshController(
      controlFinishLoad: true, controlFinishRefresh: true);
}

@riverpod
bool searchInputTextClearIconEnable(SearchInputTextClearIconEnableRef ref) {
  return ref.read(searchTextEdingControllerProvider).text.isNotEmpty;
}
