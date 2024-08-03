import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';

class LoadingWidget extends StatelessWidget {

  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: const CircularProgressIndicator(),
    );
  }
}

class Loading {
  CancelFunc? _cancelFunc;

  Loading._();

  ///显示一个Loading并返回Loading对象,可以用来控制dismiss
  ///
  ///[duration]控制自动关闭时间,默认不自动关闭
  Loading.show({Duration? duration}) {
    _cancelFunc = BotToast.showLoading(
        allowClick: false, clickClose: false, duration: duration);
  }

  void dismiss({bool showAnim = false}) {
    if (_cancelFunc == null) {
      return;
    }
    _cancelFunc!();
    _cancelFunc = null;
  }
}
