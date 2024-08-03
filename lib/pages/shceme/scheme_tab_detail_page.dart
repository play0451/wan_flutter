import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wan_flutter/entity/article_info.dart';
import 'package:wan_flutter/entity/category_info.dart';
import 'package:wan_flutter/entity/ui/article_list_item_data.dart';
import 'package:wan_flutter/pages/shceme/scheme_tab_detail_view_model.dart';
import 'package:wan_flutter/ui/article_list_item_widget.dart';
import 'package:wan_flutter/ui/loading.dart';
import 'package:wan_flutter/utils/funcs.dart';
import 'package:wan_flutter/view_model/article_list_item_widget_view_model.dart';

import '../../ui/simple_error_widget.dart';

class SchemeTabDetailPage extends ConsumerStatefulWidget {
  final CategoryInfo info;

  const SchemeTabDetailPage({super.key, required this.info});

  @override
  ConsumerState createState() => _SchemeTabDetailPageState();
}

class _SchemeTabDetailPageState extends ConsumerState<SchemeTabDetailPage>
    with AutomaticKeepAliveClientMixin {
  void _onRefresh() {
    ref
        .read(schemeTabDetailViewModelProvider(widget.info.id).notifier)
        .loadData(true);
  }

  void _onLoad() {
    ref
        .read(schemeTabDetailViewModelProvider(widget.info.id).notifier)
        .loadData(false);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    AsyncValue<List<ArticleInfo>> value =
        ref.watch(schemeTabDetailViewModelProvider(widget.info.id));
    return value.when(
        data: (list) {
          return EasyRefresh(
            //需要使用watch方法把provider添加到引用树中,否则每次使用read都会调用
            //provider的build方法,导致返回一个新对象
            //并且在使用watch时,需要传递id参数以进行区分,否则每次都会返回同一个对象
            controller: ref.watch(
                schemeTabDetailEasyRefreshControllerProvider(widget.info.id)),
            onRefresh: _onRefresh,
            onLoad: _onLoad,
            //列表
            child: ListView.separated(
                itemBuilder: (ctx, index) {
                  ArticleInfo info = list[index];
                  //使用provider观察数据,以便收藏及取消收藏操作
                  return Consumer(builder: (ctx, ref, _) {
                    ArticleListItemData? itemData = ref.watch(
                        articleListItemWidgetViewModelProvider(
                            info.toArticleListItemData()));

                    return ArticleListItemWidget(
                      itemData,
                      onTap: (data) => _onTap(ctx, data),
                      onCollect: (data) => _onCollect(ctx, ref, data),
                    );
                  });
                },
                //分割器
                separatorBuilder: (ctx, index) => const Divider(
                      height: 0.0,
                    ),
                itemCount: list.length),
          );
        },
        error: (e, trace) => SimpleErrorWidget(
              error: e,
              stackTrace: trace,
              onRetry: () => ref
                  .invalidate(schemeTabDetailViewModelProvider(widget.info.id)),
            ),
        loading: () => const LoadingWidget());
  }

  @override
  bool get wantKeepAlive => true;

  ///点击
  void _onTap(BuildContext context, ArticleListItemData item) {
    gotoWebview(context, item.title, item.url);
  }

  ///收藏,取消收藏
  void _onCollect(
      BuildContext context, WidgetRef ref, ArticleListItemData item) {
    ref
        .read(articleListItemWidgetViewModelProvider(item).notifier)
        .collect(!item.isCollect);
  }
}
