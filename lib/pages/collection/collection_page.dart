import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wan_flutter/entity/ui/article_list_item_data.dart';
import 'package:wan_flutter/global.dart';
import 'package:wan_flutter/pages/collection/collection_view_model.dart';
import 'package:wan_flutter/ui/article_list_item_widget.dart';
import 'package:wan_flutter/ui/loading.dart';
import 'package:wan_flutter/utils/funcs.dart';

import '../../ui/simple_error_widget.dart';

class CollectionPage extends ConsumerStatefulWidget {
  const CollectionPage({super.key});

  @override
  ConsumerState createState() => _CollectionPageState();
}

class _CollectionPageState extends ConsumerState<CollectionPage> {
  void _refresh() {
    ref.read(collectionViewModelProvider.notifier).loadList(true);
  }

  void _load() {
    ref.read(collectionViewModelProvider.notifier).loadList(false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text(getS().myCollection),
      ),
      body: SafeArea(
        child: Consumer(
          builder: (context, ref, child) {
            AsyncValue<List<ArticleListItemData>> value =
                ref.watch(collectionViewModelProvider);
            return value.when(
                data: (data) {
                  return EasyRefresh(
                      controller:
                          ref.watch(collectionPageRefreshControllerProvider),
                      onRefresh: _refresh,
                      onLoad: _load,
                      child: value.when(
                          data: (data) {
                            return ListView.separated(
                                itemBuilder: (lctx, index) {
                                  return ArticleListItemWidget(
                                    data[index],
                                    onTap: (item) =>
                                        gotoWebview(lctx, item.title, item.url),
                                    onCollect: (item) =>
                                        _onUncollect(lctx, item),
                                  );
                                },
                                separatorBuilder: (sctx, index) =>
                                    const Divider(
                                      height: 0.0,
                                    ),
                                itemCount: data.length);
                          },
                          error: (e, trace) => SimpleErrorWidget(
                                error: e,
                                stackTrace: trace,
                                onRetry: () =>
                                    ref.invalidate(collectionViewModelProvider),
                              ),
                          loading: () => const LoadingWidget()));
                },
                error: (e, trace) => SimpleErrorWidget(
                      error: e,
                      stackTrace: trace,
                      onRetry: () =>
                          ref.invalidate(collectionViewModelProvider),
                    ),
                loading: () => const LoadingWidget());
          },
        ),
      ),
    );
  }

  ///取消收藏
  void _onUncollect(BuildContext context, ArticleListItemData item) {
    ref
        .read(collectionViewModelProvider.notifier)
        .uncollect(item.id, item.originId);
  }
}
