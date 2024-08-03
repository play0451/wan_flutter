import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wan_flutter/global.dart';
import 'package:wan_flutter/network/api_exception.dart';
import 'package:wan_flutter/utils/exts.dart';

class SimpleErrorWidget extends StatelessWidget {
  final dynamic error;
  final StackTrace? stackTrace;
  final void Function()? onRetry;

  const SimpleErrorWidget(
      {super.key, required this.error, this.stackTrace, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      alignment: Alignment.center,
      child: SingleChildScrollView(
        child: Column(
          children: [
            _errorIcon(),
            _errorText(context),
            _retryButton(),
            _stackTrace(context)
          ],
        ),
      ),
    );
  }

  Widget _errorIcon() {
    return Icon(
      Icons.error_outline,
      color: Colors.red,
      size: 80.r,
    );
  }

  Widget _errorText(BuildContext context) {
    String? str;
    if (error is ApiException) {
      str = (error as ApiException).message;
    } else if (error is Exception) {
      str = (error as Exception).toString();
    } else {
      str = error.toString();
    }
    String text = getS().hasError + (str.isNullOrEmpty ? "" : ":$str");
    return Text(
      text,
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.red),
    );
  }

  Widget _retryButton() {
    return OutlinedButton(onPressed: onRetry, child: Text(getS().retry));
  }

  Widget _stackTrace(BuildContext context) {
    if (stackTrace == null || !kDebugMode) {
      return const SizedBox();
    }
    return Text(
      stackTrace.toString(),
      style: Theme.of(context).textTheme.bodySmall,
    );
  }
}
