import 'package:easy_refresh/easy_refresh.dart';

import '../../entity/article_info.dart';

class SchemeTabDetailUiState {
  bool isLoading = false;
  List<ArticleInfo> itemList;

  EasyRefreshController? refreshController;

  SchemeTabDetailUiState(this.itemList,
      {this.refreshController, this.isLoading = false});
}
