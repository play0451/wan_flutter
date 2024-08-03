import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LabPage extends StatelessWidget {
  const LabPage({super.key});

  @override
  Widget build(BuildContext context) {
    List<Widget> list = [
      ListTile(
        leading: const Icon(Icons.camera_alt_outlined),
        title: const Text("相机"),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.goNamed("camera"),
      ),
      ListTile(
        leading: const Icon(Icons.camera_alt_outlined),
        title: const Text("相机2"),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.goNamed("camera2"),
      ),
      ListTile(
        leading: const Icon(Icons.video_collection),
        title: const Text("视频播放器"),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.goNamed("videoPlayer"),
      ),
      ListTile(
        leading: const Icon(Icons.music_note),
        title: const Text("音频播放器"),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.goNamed("audioPlayer"),
      ),
      ListTile(
        leading: const Icon(Icons.qr_code_scanner),
        title: const Text("扫码"),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.goNamed("qrScan"),
      ),
      ListTile(
        leading: const Icon(Icons.qr_code),
        title: const Text("二维码"),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.goNamed("qrCode"),
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text("实验室"),
      ),
      body: SafeArea(
        child: ListView.separated(
            itemBuilder: (ctx, index) => list[index],
            separatorBuilder: (ctx, inde) => const Divider(
                  height: 0,
                ),
            itemCount: list.length),
      ),
    );
  }
}
