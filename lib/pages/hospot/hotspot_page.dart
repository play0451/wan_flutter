import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wan_flutter/entity/friend_sit_info.dart';
import 'package:wan_flutter/entity/hot_key_info.dart';
import 'package:wan_flutter/global.dart';
import 'package:wan_flutter/pages/hospot/hotspot_ui_data.dart';
import 'package:wan_flutter/pages/hospot/hotspot_view_model.dart';
import 'package:wan_flutter/ui/loading.dart';
import 'package:wan_flutter/utils/funcs.dart';

import '../../ui/simple_error_widget.dart';

class HotspotPage extends ConsumerStatefulWidget {
  const HotspotPage({super.key});

  @override
  ConsumerState createState() => _HotspotPageState();
}

class _HotspotPageState extends ConsumerState<HotspotPage>
    with AutomaticKeepAliveClientMixin<HotspotPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Consumer(
      builder: (context, ref, child) {
        AsyncValue<HotspotUiData> value = ref.watch(hotspotViewModelProvider);
        return value.when(
            data: (data) {
              return SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _getHotKeys(context, data.hotkeyList),
                      const Divider(),
                      _getFirendSites(context, data.frientSiteLit)
                    ],
                  ),
                ),
              );
            },
            error: (e, trace) => SimpleErrorWidget(
                  error: e,
                  stackTrace: trace,
                  onRetry: () => ref.invalidate(hotspotViewModelProvider),
                ),
            loading: () => const LoadingWidget());
      },
    );
  }

  @override
  bool get wantKeepAlive => true;

  ///获取标题文本
  Widget _getTitleText(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.headlineSmall,
    );
  }

  ///获取跨行容器
  Widget _getWrap(List<Widget> chilren) {
    return Wrap(
      direction: Axis.horizontal,
      spacing: 10.w,
      runSpacing: 5.h,
      children: chilren,
    );
  }

  ///获取列表条目
  Widget _getListItem(String title, void Function() onPressed) {
    return SizedBox(
      height: 32.sp,
      child: OutlinedButton(
        onPressed: onPressed,
        style: ButtonStyle(
            padding:
                WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 15.w)),
            shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r)))),
        child: Text(
          title,
          style: TextStyle(fontSize: 12.sp),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  ///获取热门搜索
  Widget _getHotKeys(BuildContext context, List<HotKeyInfo> list) {
    List<Widget> items = list.map((e) {
      return _getListItem(
          e.name, () => gotoSearch(context, searchContent: e.name));
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _getTitleText(getS().hotSearch),
        SizedBox(
          height: 5.h,
        ),
        _getWrap(items)
      ],
    );
  }

  ///获取常用网站
  Widget _getFirendSites(BuildContext context, List<FriendSitInfo> list) {
    List<Widget> items = list.map((e) {
      return _getListItem(e.name, () => gotoWebview(context, e.name, e.link));
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _getTitleText(getS().friendSite),
        SizedBox(
          height: 5.h,
        ),
        _getWrap(items)
      ],
    );
  }
}
