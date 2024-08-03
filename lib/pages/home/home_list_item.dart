import 'package:wan_flutter/entity/article_info.dart';
import 'package:wan_flutter/entity/ui/article_list_item_data.dart';

///主页列表条目
class HomeListItem {
  late HomeListItemType type;
  ArticleListItemData? item;
  List<ArticleListItemData>? items;

  ///轮播图
  HomeListItem.banner(List<ArticleListItemData> list) {
    type = HomeListItemType.banner;
    items = list;
    item = null;
  }

  ///条目
  HomeListItem.item(ArticleListItemData info) {
    type = HomeListItemType.item;
    item = info;
    items = null;
  }
}

///主页列表条目类型
enum HomeListItemType {
  ///轮播图
  banner,

  ///条目
  item;
}
