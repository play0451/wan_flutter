import '../../entity/article_info.dart';

///搜索结果
class SearchResultData {
  ///搜索历史,与文章列表互斥
  List<String>? histories;

  ///文章列表,与搜索历史互斥
  List<ArticleInfo?>? articles;

  SearchResultData.histories(this.histories);

  SearchResultData.articles(this.articles);
}
