import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:wan_flutter/entity/ui/article_list_item_data.dart';
import 'package:wan_flutter/global.dart';
import 'package:wan_flutter/pages/search/search_result_data.dart';
import 'package:wan_flutter/pages/search/search_view_model.dart';
import 'package:wan_flutter/ui/article_list_item_widget.dart';
import 'package:wan_flutter/ui/loading.dart';
import 'package:wan_flutter/utils/funcs.dart';
import 'package:wan_flutter/view_model/article_list_item_widget_view_model.dart';

import '../../entity/article_info.dart';
import '../../ui/simple_error_widget.dart';

class SearchPage extends ConsumerStatefulWidget {
  final String? initContent;

  const SearchPage({super.key, this.initContent});

  @override
  ConsumerState createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((d) {
      _initData();
    });
  }

  void _initData() {
    if (widget.initContent != null) {
      ref.watch(searchTextEdingControllerProvider).text = widget.initContent!;
      ref.invalidate(searchResultDataViewModelProvider);
    }
    ref.invalidate(searchInputTextClearIconEnableProvider);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _getAppBar(context),
      body: SafeArea(
        child: _getBody(context),
      ),
    );
  }

  ///返回AppBar
  AppBar _getAppBar(BuildContext context) {
    return AppBar(
      leading: const SizedBox(),
      leadingWidth: 0.0,
      //使用此属性控制在滚动时appbar是否改变颜色
      forceMaterialTransparency: true,
      title: Row(
        children: [
          //输入框
          Expanded(
              child: Container(
            height: 25.h,
            padding: EdgeInsets.only(left: 10.w),
            decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(90.r)),
            child: _getAppBarTextInput(),
          )),
          SizedBox(
            width: 15.w,
          ),
          _getAppBarCancelBtn(context)
        ],
      ),
    );
  }

  ///返回AppBar输入框
  Widget _getAppBarTextInput() {
    return Consumer(
      builder: (ctx, ref, _) {
        return TextField(
          controller: ref.watch(searchTextEdingControllerProvider),
          textInputAction: TextInputAction.search,
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: Colors.grey[700]),
          decoration: InputDecoration(
              contentPadding: EdgeInsets.zero,
              icon: Icon(
                Icons.search,
                color: Colors.grey[700],
                size: 18.r,
              ),
              border: const OutlineInputBorder(borderSide: BorderSide.none),
              suffixIcon: Consumer(builder: (sictx, siref, _) {
                bool bo = siref.watch(searchInputTextClearIconEnableProvider);
                if (!bo) {
                  return const SizedBox();
                }
                return GestureDetector(
                  child: Icon(
                    Icons.close,
                    color: Colors.grey[700],
                    size: 18.r,
                  ),
                  onTap: () => _clearText(siref),
                );
              })),
          onChanged: (str) => _onInputChange(str, ref),
          onSubmitted: (str) => _onSearch(str, ref),
        );
      },
    );
  }

  ///输入框文本改变
  void _onInputChange(String str, WidgetRef ref) {
    ref.invalidate(searchInputTextClearIconEnableProvider);
    if (str.isEmpty) {
      ref.invalidate(searchResultDataViewModelProvider);
    }
  }

  ///返回AppBar取消按钮
  Widget _getAppBarCancelBtn(BuildContext context) {
    return GestureDetector(
      child: Text(
        getS().cancel,
        style: Theme.of(context).textTheme.titleSmall,
      ),
      onTap: () {
        context.pop();
      },
    );
  }

  ///清空文本
  void _clearText(WidgetRef ref) {
    ref.read(searchTextEdingControllerProvider).text = "";
    ref.invalidate(searchInputTextClearIconEnableProvider);
    ref.invalidate(searchResultDataViewModelProvider);
  }

  ///搜索
  void _onSearch(String str, WidgetRef ref) {
    ref.read(searchResultDataViewModelProvider.notifier).search(str);
  }

  ///刷新
  void _onRefresh() {
    ref.watch(searchResultDataViewModelProvider.notifier).loadSearchList(true);
  }

  ///加载更多
  void _onLoad() {
    ref.watch(searchResultDataViewModelProvider.notifier).loadSearchList(false);
  }

  ///返回内容
  Widget _getBody(BuildContext context) {
    return Consumer(builder: (ctx, ref, _) {
      AsyncValue<SearchResultData> value =
          ref.watch(searchResultDataViewModelProvider);
      return value.when(
          data: (data) {
            //搜索历史
            if (data.histories != null) {
              return _getBodySearchHistroies(ctx, data.histories!);
              //搜索结果
            } else if (data.articles != null) {
              return _getBodySearchResult(context, ref, data.articles!);
            } else {
              return const SizedBox();
            }
          },
          error: (e, trace) => SimpleErrorWidget(
                error: e,
                stackTrace: trace,
                onRetry: () =>
                    ref.invalidate(searchResultDataViewModelProvider),
              ),
          loading: () => const LoadingWidget());
    });
  }

  ///返回搜索记录
  Widget _getBodySearchHistroies(BuildContext context, List<String> list) {
    TextStyle? textStyle = Theme.of(context)
        .textTheme
        .bodySmall
        ?.copyWith(color: Colors.grey[600]);
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              children: [
                Text(
                  getS().searchHistories,
                  style: textStyle,
                ),
                const Spacer(),
                GestureDetector(
                  child: Text(
                    getS().clear,
                    style: textStyle,
                  ),
                  onTap: () => _clearSearchHistories(ref),
                )
              ],
            ),
          ),
          Wrap(
            children: list.map((e) {
              return TextButton(
                  onPressed: () => _onSearchHistories(e, ref), child: Text(e));
            }).toList(),
          )
        ],
      ),
    );
  }

  ///返回搜索结果
  Widget _getBodySearchResult(
      BuildContext context, WidgetRef ref, List<ArticleInfo?> list) {
    EasyRefreshController controller =
        ref.watch(searchRefreshControllerProvider);
    return EasyRefresh(
      controller: controller,
      onRefresh: _onRefresh,
      onLoad: _onLoad,
      child: ListView.separated(
          itemBuilder: (ctx, index) {
            return Consumer(builder: (ctx, ref, _) {
              ArticleListItemData? refData = ref.watch(
                  articleListItemWidgetViewModelProvider(
                      list[index]?.toArticleListItemData()));
              return ArticleListItemWidget(
                refData,
                onTap: (item) => _onItemTap(ctx, item),
                onCollect: (item) => _onItemCollect(ctx, ref, item),
              );
            });
          },
          separatorBuilder: (ctx, inde) => const Divider(
                height: 0.0,
              ),
          itemCount: list.length),
    );
  }

  ///使用搜索记录
  void _onSearchHistories(String str, WidgetRef ref) {
    ref.read(searchResultDataViewModelProvider.notifier).search(str);
    ref.read(searchTextEdingControllerProvider).text = str;
    ref.invalidate(searchInputTextClearIconEnableProvider);
  }

  ///点击文章
  void _onItemTap(BuildContext context, ArticleListItemData data) {
    gotoWebview(context, data.title, data.url);
  }

  ///收藏,取消收藏
  void _onItemCollect(
      BuildContext context, WidgetRef ref, ArticleListItemData data) {
    ref
        .read(articleListItemWidgetViewModelProvider(data).notifier)
        .collect(!data.isCollect);
  }

  ///清空搜索记录
  void _clearSearchHistories(WidgetRef ref) {
    ref.read(searchResultDataViewModelProvider.notifier).clearHistories();
  }
}
