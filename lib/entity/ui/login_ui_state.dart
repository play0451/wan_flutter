import 'package:wan_flutter/entity/login_info.dart';
import 'package:wan_flutter/network/api_exception.dart';

class LoginUiState {
  bool isSuccess;
  LoginInfo? loginInfo;
  ApiException? exception;

  LoginUiState.success(this.loginInfo) : isSuccess = true {
    exception = null;
  }

  LoginUiState.failed(this.exception) : isSuccess = false {
    loginInfo = null;
  }
}
