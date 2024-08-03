import 'package:wan_flutter/entity/login_info.dart';
import 'package:wan_flutter/network/http.dart';
import 'package:wan_flutter/network/urls.dart';
import 'package:wan_flutter/utils/logger.dart';
import 'package:wan_flutter/utils/sp_util.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'common_view_model.g.dart';

@Riverpod(keepAlive: true)
class LoginInfoViewModel extends _$LoginInfoViewModel {
  @override
  FutureOr<LoginInfo?> build() async {
    return SpUtil.getLoginInfo();
  }

  ///设置登录信息
  void setLoginInfo(LoginInfo info) async {
    await SpUtil.setLoginInfo(info);
    ref.invalidateSelf();
  }

  //清除登录信息
  void clearLoginInfo() async {
    await SpUtil.removeLoginInfo();
    ref.invalidateSelf();
  }
}

@riverpod
class LoginOutViewModel extends _$LoginOutViewModel {
  @override
  bool? build() {
    return null;
  }

  ///登出
  void loginOut() async {
    try {
      await Http.instance.get(Urls.logout);
    } catch (e) {
      logger.e(e);
    }
    //清除cookies
    SpUtil.remove(SpUtil.keyCookies);
    //清除登录信息
    SpUtil.removeLoginInfo();
    //失效provider
    ref.invalidate(loginInfoViewModelProvider);
  }
}
