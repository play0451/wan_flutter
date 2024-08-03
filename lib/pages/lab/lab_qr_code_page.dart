import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:wan_flutter/generated/assets.dart';

class LabQrCodePage extends StatefulWidget {
  const LabQrCodePage({super.key});

  @override
  State<LabQrCodePage> createState() => _LabQrCodePageState();
}

class _LabQrCodePageState extends State<LabQrCodePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("二维码"),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Text("背影"),
              QrImageView(
                data: "背影",
                size: 100.r,
              ),
              const Text("我与父亲不相见已二年余了"),
              QrImageView(
                data: "我与父亲不相见已二年余了",
                size: 100.r,
                padding: EdgeInsets.all(30.r),
              ),
              const Text("我最不能忘记的是他的背影"),
              QrImageView(
                data: "我最不能忘记的是他的背影",
                size: 100.r,
                backgroundColor: Colors.lightBlue,
              ),
              const Text("那年冬天，祖母死了"),
              QrImageView(
                data: "那年冬天，祖母死了",
                size: 100.r,
                gapless: false,
              ),
              const Text("父亲的差使也交卸了，正是祸不单行的日子"),
              QrImageView(
                data: "父亲的差使也交卸了，正是祸不单行的日子",
                size: 100.r,
                gapless: false,
                version: 10,
              ),
              const Text("我从北京到徐州，打算跟着父亲奔丧回家"),
              QrImageView(
                data: "我从北京到徐州，打算跟着父亲奔丧回家",
                size: 100.r,
                gapless: false,
                embeddedImage: const AssetImage(Assets.assetsBeiying),
                embeddedImageStyle: QrEmbeddedImageStyle(
                    size: Size.square(40.r)),
              ),
              const Text("到徐州见着父亲，看见满院狼藉的东西"),
              QrImageView(
                data: "到徐州见着父亲，看见满院狼藉的东西",
                size: 100.r,
                gapless: false,
                semanticsLabel: "到徐州见着父亲，看见满院狼藉的东西",
                eyeStyle: const QrEyeStyle(
                    eyeShape: QrEyeShape.circle, color: Colors.amber),
              ),
              const Text("又想起祖母，不禁簌簌地流下眼泪"),
              QrImageView(
                data: "又想起祖母，不禁簌簌地流下眼泪",
                size: 100.r,
                gapless: false,
                dataModuleStyle: const QrDataModuleStyle(
                    dataModuleShape: QrDataModuleShape.circle,
                    color: Colors.indigo),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
