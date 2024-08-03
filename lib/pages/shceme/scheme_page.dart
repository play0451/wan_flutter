import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:wan_flutter/entity/category_info.dart';
import 'package:wan_flutter/pages/shceme/scheme_view_model.dart';
import 'package:wan_flutter/ui/loading.dart';

import '../../ui/simple_error_widget.dart';

class SchemePage extends ConsumerStatefulWidget {
  const SchemePage({super.key});

  @override
  ConsumerState createState() => _SchemePageState();
}

class _SchemePageState extends ConsumerState<SchemePage>
    with AutomaticKeepAliveClientMixin<SchemePage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    AsyncValue<List<CategoryInfo>> value =
        ref.watch(schemeListViewModelProvider);

    return value.when(
        data: (data) {
          return ListView.separated(
            itemBuilder: (ctx, index) => _getListItem(ctx, data[index]),
            separatorBuilder: (ctx, index) => const Divider(
              height: 0.0,
            ),
            itemCount: data.length,
          );
        },
        error: (e, trace) => SimpleErrorWidget(
              error: e,
              stackTrace: trace,
              onRetry: () => ref.invalidate(schemeListViewModelProvider),
            ),
        loading: () => const LoadingWidget());
  }

  @override
  bool get wantKeepAlive => true;

  Widget _getListItem(BuildContext context, CategoryInfo info) {
    List<Widget> list = info.children.map((e) {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
        decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).colorScheme.primary),
            borderRadius: BorderRadius.circular(4.r)),
        child: Text(
          e.name,
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: Theme.of(context).colorScheme.primary),
        ),
      );
    }).toList();
    return InkWell(
      child: Container(
        padding: EdgeInsets.all(10.r),
        child: Row(
          children: [
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  info.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                SizedBox(
                  height: 4.h,
                ),
                Wrap(
                  spacing: 10.w,
                  runSpacing: 5.h,
                  children: list,
                )
              ],
            )),
            const Icon(Icons.chevron_right)
          ],
        ),
      ),
      onTap: () => _toSchemeTabPage(context, info),
    );
  }

  void _toSchemeTabPage(BuildContext context, CategoryInfo info) {
    context.goNamed("schemeTab", extra: info.children);
  }
}
