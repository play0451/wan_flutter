class Urls {
  static String randomImg({int width = 200, int height = 200}) =>
      "https://picsum.photos/$width/$height";

  ///banner列表
  static const String bannerList = "/banner/json";

  ///首页文章列表
  static String articleList(int pageIndex, [int pageSize = 20]) {
    return "/article/list/$pageIndex/json?page_size=$pageSize";
  }

  ///置顶文章列表
  static const String topList = "/article/top/json";

  ///搜索热词
  static const String hotKey = "/hotkey/json";

  ///常用网站
  static const String friendSit = "/friend/json";

  ///注册
  static const String register = "/user/register";

  ///登录
  static const String login = "/user/login";

  //登出
  static const String logout = "/user/logout/json";

  static String collect(int id) => "/lg/collect/$id/json";

  static String uncollectByHome(int id) => "/lg/uncollect_originId/$id/json";

  static const String categoryList = "/tree/json";

  ///体系文章列表
  static String categoryArticleList(int pageIndex, int cid,
      [int pageSize = 20]) {
    return "/article/list/$pageIndex/json?cid=$cid&page_size=$pageSize";
  }

  ///搜索列表
  static String searchList(int pageIndex, [int pageSize = 20]) {
    return "/article/query/$pageIndex/json?page_size=$pageSize";
  }

  ///收藏的文章列表
  static String collectedArticleList(int pageIndex, [int pageSize = 20]) =>
      "/lg/collect/list/$pageIndex/json?page_size=$pageSize";

  ///取消我的收藏中的文章
  static String uncollectMyCollectedArticle(int id) => "/lg/uncollect/$id/json";
}
