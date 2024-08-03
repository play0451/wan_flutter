import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wan_flutter/entity/login_info.dart';
import 'package:wan_flutter/entity/ui/login_ui_state.dart';
import 'package:wan_flutter/network/api_exception.dart';
import 'package:wan_flutter/network/api_response.dart';
import 'package:wan_flutter/network/http.dart';
import 'package:wan_flutter/network/urls.dart';
import 'package:wan_flutter/utils/sp_util.dart';
import 'package:wan_flutter/view_model/common_view_model.dart';

part 'login_view_model.g.dart';

@riverpod
class LoginViewModel extends _$LoginViewModel {
  LoginUiState? _uiState;

  @override
  LoginUiState? build() {
    return _uiState;
  }

  ///登录
  void login() async {
    String userName = ref.read(loginUserNameTextEditingControllerProvider).text;
    String password = ref.read(loginPasswordTextEditingControllerProvider).text;
    if (userName.isEmpty || password.isEmpty) {
      return;
    }
    LoginUiState uiState;
    try {
      FormData data =
          FormData.fromMap({"username": userName, "password": password});
      ApiResponse<LoginInfo> response =
          await Http.instance.post(Urls.login, data: data);

      if (response.isSuccess && response.data != null) {
        //保存登录信息
        SpUtil.setLoginInfo(response.data!);
        //失效provider
        ref.invalidate(loginInfoViewModelProvider);
        uiState = LoginUiState.success(response.data);
      } else {
        uiState =
            LoginUiState.failed(ApiException(response.code, response.msg));
      }
    } catch (e) {
      ApiException exception = ApiException.from(e);
      uiState = LoginUiState.failed(exception);
    }
    state = uiState;
  }
}

@riverpod
TextEditingController loginUserNameTextEditingController(
    LoginUserNameTextEditingControllerRef ref) {
  return TextEditingController();
}

@riverpod
TextEditingController loginPasswordTextEditingController(
    LoginPasswordTextEditingControllerRef ref) {
  return TextEditingController();
}
