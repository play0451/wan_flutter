import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wan_flutter/global.dart';

///置顶组件
class TopUpWidget extends StatelessWidget {
  const TopUpWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
      decoration: BoxDecoration(
          border: const Border.symmetric(
              horizontal: BorderSide(color: Colors.red),
              vertical: BorderSide(color: Colors.red)),
          borderRadius: BorderRadius.circular(3.r)),
      child: Text(
        getS().topUp,
        style: TextStyle(color: Colors.red, fontSize: 10.sp),
      ),
    );
  }
}
