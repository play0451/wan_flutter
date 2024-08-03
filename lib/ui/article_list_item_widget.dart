import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wan_flutter/entity/ui/article_list_item_data.dart';
import 'package:wan_flutter/ui/top_up_widget.dart';

///文章列表条目组件
class ArticleListItemWidget extends ConsumerWidget {
  final ArticleListItemData? item;
  final void Function(ArticleListItemData item)? onTap;
  final void Function(ArticleListItemData item)? onCollect;

  const ArticleListItemWidget(this.item,
      {super.key, this.onTap, this.onCollect});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (item == null) {
      return const SizedBox();
    }
    ArticleListItemData data = item!;

    List<Widget> topRowList = [];
    TextStyle? titleStyle = Theme.of(context)
        .textTheme
        .titleSmall
        ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant);
    TextStyle? otherStyle = Theme.of(context)
        .textTheme
        .bodySmall
        ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant);

    if (data.isTop) {
      topRowList
        ..add(const TopUpWidget())
        ..add(SizedBox(
          width: 5.w,
        ));
    }
    topRowList.addAll([
      Text(
        data.author,
        style: titleStyle,
      ),
      const Spacer(),
      Text(
        data.date,
        style: otherStyle,
      )
    ]);

    String chapter = "";
    if (data.superChapter.isNotEmpty) {
      chapter = "${data.superChapter}/";
    }
    chapter += data.chapter;

    return InkWell(
      child: Container(
        padding: EdgeInsets.only(left: 15.w, top: 5.h, bottom: 5.h),
        child: Row(
          children: [
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //置顶、作者、时间
                Row(
                  children: topRowList,
                ),
                SizedBox(
                  height: 5.h,
                ),
                //标题
                Text(
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  data.title,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                SizedBox(
                  height: 5.h,
                ),
                //分类
                Text(
                  chapter,
                  style: otherStyle,
                ),
              ],
            )),
            //收藏按钮
            IconButton(
              onPressed: () {
                if (onCollect != null) {
                  onCollect!(data);
                }
              },
              isSelected: data.isCollect,
              icon: const Icon(Icons.favorite_border),
              selectedIcon: const Icon(Icons.favorite),
              color: Colors.red,
            ),
          ],
        ),
      ),
      onTap: () {
        if (onTap != null) {
          onTap!(data);
        }
      },
    );
  }
}
