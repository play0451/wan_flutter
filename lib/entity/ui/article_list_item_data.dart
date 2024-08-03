import 'package:wan_flutter/entity/article_info.dart';
import 'package:wan_flutter/entity/banner_info.dart';
import 'package:wan_flutter/entity/collected_article_info.dart';

///文章列表条目数据
class ArticleListItemData {
  int id;

  ///标题
  String title;

  ///作者
  String author;

  ///日期
  String date;

  ///分类
  String chapter;

  //上级分类
  String superChapter;

  ///是否置顶
  bool isTop;

  ///是否收藏
  bool isCollect;

  ///图片地址
  String imgPath;

  ///文章链接
  String url;

  ///原始ID
  int originId;

  ArticleListItemData(
      {required this.id,
      required this.title,
      required this.url,
      this.author = "",
      this.date = "",
      this.chapter = "",
      this.superChapter = "",
      this.isTop = false,
      this.isCollect = false,
      this.imgPath = "",
      this.originId = -1});
}

extension BannerInfoArticleListItemDataExt on BannerInfo {
  ArticleListItemData toArticleListItemData() {
    return ArticleListItemData(
        id: id, title: title, url: url, imgPath: imagePath);
  }
}

extension ArticleInfoArticleListItemDataExt on ArticleInfo {
  ArticleListItemData toArticleListItemData({bool isTop = false}) {
    return ArticleListItemData(
        id: id,
        title: title,
        url: link,
        author: author.isEmpty ? shareUser : author,
        date: (niceShareDate.isEmpty || niceShareDate == "未知时间")
            ? niceDate
            : niceShareDate,
        chapter: chapterName,
        superChapter: superChapterName,
        isTop: isTop,
        isCollect: collect);
  }
}

extension CollectedArticleInfoArticleListItemDataExt on CollectedArticleInfo {
  ArticleListItemData toArticleListItemData() {
    return ArticleListItemData(
        id: id,
        title: title,
        url: link,
        date: niceDate,
        chapter: chapterName,
        isCollect: true,
        originId: originId);
  }
}
