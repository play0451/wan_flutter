import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wan_flutter/entity/ui/article_list_item_data.dart';
import 'package:wan_flutter/network/api_exception.dart';
import 'package:wan_flutter/pages/home/home_list_item.dart';
import 'package:wan_flutter/pages/home/home_view_model.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:wan_flutter/ui/loading.dart';
import 'package:wan_flutter/ui/simple_error_widget.dart';
import 'package:wan_flutter/utils/exts.dart';
import 'package:wan_flutter/utils/logger.dart';
import 'package:wan_flutter/view_model/article_list_item_widget_view_model.dart';

import 'package:flutter_swiper_view/flutter_swiper_view.dart';
import 'package:wan_flutter/view_model/common_view_model.dart';

import '../../ui/article_list_item_widget.dart';
import '../../utils/funcs.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage>
    with AutomaticKeepAliveClientMixin<HomePage> {
  bool _isLoaded = false;

  //Loading
  @override
  void initState() {
    super.initState();
    //因为loginInfoViewModelProvider使用的是invalidateSelf()刷新的数据
    //并且loginInfoViewModelProvider是AsyncNotifierProvider类型,刷新数据时会发送loading状态
    //所以监听器会被调用两次,需要过滤
    //另外在监听时就会build数据,又因为是AsyncNotifierProvider类型的,会先把数据设为loading状态
    //然后设为正确数据,此时数据发生了变化就会发送,所以导致看起来刚listen了就收到了数据
    //可以通过预先listen或watch的方式构建数据,例如在main.dart中listen
    //但是在此项目中,因为main.dart启动后立刻进入到此页面
    //loginInfoViewModelProvider的异步创建数据过程还没有结束这里就进行监听了
    //所以当数据构建完成后依然会调用回调,可以通过delay的方式进行测试
    //delay后只有在数据改变后才会调用回调,但是依然会遵循上边写的调用两次的逻辑
    ref.listenManual(loginInfoViewModelProvider, (oldValue, value) {
      if (!_isLoaded || value.isLoading) {
        return;
      }
      ref.read(homeViewModelProvider.notifier).getItemList(true);
    });
  }

  void _onRefresh() {
    ref.read(homeViewModelProvider.notifier).getItemList(true);
  }

  void _onLoad() {
    ref.read(homeViewModelProvider.notifier).getItemList(false);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    AsyncValue<List<HomeListItem>> value = ref.watch(homeViewModelProvider);
    return value.when(
        data: (list) {
          _isLoaded = true;
          //对于scroll嵌套的情况,需要使用builder,并传递physics给listView,否则子scroll会影响header和footer
          return EasyRefresh.builder(
            childBuilder: (ctx, physics) => getListView(physics, list),
            onRefresh: _onRefresh,
            onLoad: _onLoad,
            controller: ref.watch(homeRefreshControllerProvider),
          );
        },
        error: (e, trace) => SimpleErrorWidget(
              error: e,
              stackTrace: trace,
              onRetry: () => ref.invalidate(homeViewModelProvider),
            ),
        loading: () => const LoadingWidget());
  }

  @override
  bool get wantKeepAlive => true;

  Widget getListView(ScrollPhysics physics, List<HomeListItem> list) {
    return ListView.separated(
        physics: physics,
        itemBuilder: (ctx, index) {
          HomeListItem item = list[index];
          return switch (item.type) {
            //轮播图
            HomeListItemType.banner => _Swiper(itemList: item.items),
            //单个条目
            HomeListItemType.item => Consumer(
                builder: (cctx, cref, _) {
                  ArticleListItemData? data = ref
                      .watch(articleListItemWidgetViewModelProvider(item.item));
                  return ArticleListItemWidget(
                    data,
                    onTap: (it) {
                      gotoWebview(ctx, it.title, it.url);
                    },
                    onCollect: (it) => _onCollect(it, ref),
                  );
                },
              ),
          };
        },
        separatorBuilder: (ctx, index) => const Divider(
              height: 0.0,
            ),
        itemCount: list.length);
  }

  void _onCollect(ArticleListItemData data, WidgetRef ref) async {
    ref
        .read(articleListItemWidgetViewModelProvider(data).notifier)
        .collect(!data.isCollect);
  }
}

///轮播图
class _Swiper extends StatelessWidget {
  final List<ArticleListItemData>? itemList;

  const _Swiper({super.key, required this.itemList});

  Widget _makeItem(String url) {
    return Image.network(
      url,
      fit: BoxFit.cover,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (itemList.isNullOrEmpty) {
      return const SizedBox();
    }
    return SizedBox(
      height: 150.h,
      child: Swiper(
        autoplay: true,
        itemCount: itemList!.length,
        itemBuilder: (ctx, index) => _makeItem(itemList![index].imgPath),
        pagination: const SwiperPagination(alignment: Alignment.bottomCenter),
        onTap: (index) =>
            gotoWebview(context, itemList![index].title, itemList![index].url),
      ),
    );
  }
}
