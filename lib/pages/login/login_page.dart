import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wan_flutter/global.dart';
import 'package:wan_flutter/pages/login/login_view_model.dart';
import 'package:wan_flutter/ui/loading.dart';
import 'package:wan_flutter/utils/funcs.dart';

import '../../network/urls.dart';

///登录页面
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey();

  Loading? _loding;

  @override
  void initState() {
    super.initState();
    ref.listenManual(loginViewModelProvider, (oldValue, newValue) {
      _loding?.dismiss();
      if (newValue == null) {
        return;
      }
      if (newValue.isSuccess) {
        showToast(getS().loginSuccess);
        Navigator.pop(context);
      } else {
        showToast(newValue.exception?.message ?? getS().loginFailed);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(loginViewModelProvider);
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        alignment: Alignment.topCenter,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                SizedBox(
                  height: 60.h,
                ),
                //图标
                SizedBox(
                  width: 150.r,
                  height: 150.r,
                  child: CircleAvatar(
                    backgroundImage: NetworkImage(Urls.randomImg()),
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
                //用户名输入框
                _makeTextInput(
                    context,
                    TextInputType.emailAddress,
                    TextInputAction.next,
                    ref.watch(loginUserNameTextEditingControllerProvider),
                    false,
                    Icons.person,
                    getS().userName,
                    Theme.of(context).colorScheme.onSurface,
                    null,
                    32,
                    [
                      FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z_0-9]'))
                    ],
                    _validUserName,
                    _saveUserName),
                SizedBox(
                  height: 10.h,
                ),
                //密码输入框
                _makeTextInput(
                    context,
                    TextInputType.visiblePassword,
                    TextInputAction.done,
                    ref.watch(loginPasswordTextEditingControllerProvider),
                    true,
                    Icons.key,
                    getS().password,
                    Theme.of(context).colorScheme.onSurface,
                    null,
                    16,
                    null,
                    _validPassword,
                    _savePassword),
                SizedBox(
                  height: 20.h,
                ),
                //登录按钮
                SizedBox(
                  width: 200.w,
                  child: OutlinedButton(
                      onPressed: () => _onLogin(context),
                      child: Text(getS().login)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _makeTextInput(
      BuildContext contxt,
      TextInputType inputType,
      TextInputAction actionType,
      TextEditingController controller,
      bool isPassword,
      IconData icon,
      String label,
      Color textColor,
      String? error,
      int maxLength,
      List<TextInputFormatter>? formatter,
      String? Function(String?) validator,
      void Function(BuildContext, String?) onSaved) {
    return TextFormField(
      style: TextStyle(color: textColor),
      controller: controller,
      cursorColor: textColor,
      keyboardType: inputType,
      textInputAction: actionType,
      obscureText: isPassword,
      maxLength: maxLength,
      inputFormatters: formatter,
      decoration: InputDecoration(
        prefixIcon: Icon(
          icon,
          color: textColor,
        ),
        counterStyle: TextStyle(color: textColor),
        labelText: label,
        labelStyle: TextStyle(color: textColor),
        errorStyle: const TextStyle(color: Colors.red),
        focusedBorder:
            UnderlineInputBorder(borderSide: BorderSide(color: textColor)),
      ),
      validator: validator,
      onSaved: (str) => onSaved(contxt, str),
    );
  }

  String? _validUserName(String? str) {
    if (str == null || str.length < 6) {
      return getS().userNameError;
    }
    return null;
  }

  void _saveUserName(BuildContext context, String? str) {
    if (str == null || str.isEmpty) {
      return;
    }
    //context.read<AuthViewModel>().loginData.userName = str;
  }

  String? _validPassword(String? str) {
    if (str == null || str.length < 6) {
      return getS().passwordError;
    }
    return null;
  }

  void _savePassword(BuildContext context, String? str) {
    if (str == null || str.isEmpty) {
      return;
    }
  }

  void _onLogin(BuildContext context) async {
    if (_formKey.currentState == null || !_formKey.currentState!.validate()) {
      return;
    }
    _formKey.currentState!.save();
    _loding = Loading.show();
    ref.read(loginViewModelProvider.notifier).login();
  }
}
