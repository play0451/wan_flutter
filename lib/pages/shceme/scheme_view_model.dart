import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wan_flutter/network/api_response.dart';
import 'package:wan_flutter/network/http.dart';
import 'package:wan_flutter/network/urls.dart';

import '../../entity/category_info.dart';

part 'scheme_view_model.g.dart';

@riverpod
class SchemeListViewModel extends _$SchemeListViewModel {
  @override
  FutureOr<List<CategoryInfo>> build() async {
    ApiResponse<List<CategoryInfo>> response =
        await Http.instance.get(Urls.categoryList);

    return response.data ?? [];
  }
}
