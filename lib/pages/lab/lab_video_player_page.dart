import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';
import 'package:wan_flutter/generated/assets.dart';

class LabVideoPlayerPage extends StatefulWidget {
  const LabVideoPlayerPage({super.key});

  @override
  State<LabVideoPlayerPage> createState() => _LabVideoPlayerPageState();
}

class _LabVideoPlayerPageState extends State<LabVideoPlayerPage> {
  VideoPlayerController? _netController;
  VideoPlayerController? _localController;

  @override
  void initState() {
    super.initState();

    _initNetVideo();
    _initLocalVideo();
  }

  void _initNetVideo() async {
    //设置mixWithOthers属性可与其他视频同时播放,如果要同时播放,必须每个controller都设置,默认false
    _netController = VideoPlayerController.networkUrl(
        Uri.parse(
            "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"),
        videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true));
    await _netController?.initialize();
    setState(() {
      _netController?.play();
    });
  }

  void _initLocalVideo() async {
    //设置mixWithOthers属性可与其他视频同时播放,如果要同时播放,必须每个controller都设置,默认false
    _localController = VideoPlayerController.asset(Assets.assetsButterfly209,
        videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true));
    await _localController?.initialize();
    setState(() {
      _localController?.play();
    });
  }

  @override
  void dispose() {
    _netController?.dispose();
    _localController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("视频播放器"),
        ),
        body: Column(
          children: [
            Text(
              "在线视频",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            (_netController != null && _netController!.value.isInitialized)
                ? Column(
                    children: [
                      AspectRatio(
                        aspectRatio: _netController!.value.aspectRatio,
                        child: VideoPlayer(_netController!),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                              onPressed: _netPlay,
                              icon: const Icon(Icons.play_arrow)),
                          IconButton(
                              onPressed: _netPause,
                              icon: const Icon(Icons.pause)),
                          IconButton(
                              onPressed: _netLoop,
                              icon: const Icon(Icons.loop)),
                        ],
                      )
                    ],
                  )
                : Container(),
            SizedBox(
              height: 10.h,
            ),
            Text(
              "本地Assets视频",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            (_localController != null && _localController!.value.isInitialized)
                ? Column(
                    children: [
                      AspectRatio(
                        aspectRatio: _localController!.value.aspectRatio,
                        child: VideoPlayer(_localController!),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                              onPressed: _localPlay,
                              icon: const Icon(Icons.play_arrow)),
                          IconButton(
                              onPressed: _localPause,
                              icon: const Icon(Icons.pause)),
                          IconButton(
                              onPressed: _localLoop,
                              icon: const Icon(Icons.loop)),
                        ],
                      )
                    ],
                  )
                : Container(),
          ],
        ));
  }

  void _netPlay() {
    if (_netController == null || !_netController!.value.isInitialized) {
      return;
    }
    _netController?.play();
  }

  void _netPause() {
    if (_netController == null || !_netController!.value.isInitialized) {
      return;
    }
    _netController?.pause();
  }

  void _netLoop() {
    if (_netController == null || !_netController!.value.isInitialized) {
      return;
    }
    _netController?.setLooping(!_netController!.value.isLooping);
  }

  void _localPlay() {
    if (_localController == null || !_localController!.value.isInitialized) {
      return;
    }
    _localController?.play();
  }

  void _localPause() {
    if (_localController == null || !_localController!.value.isInitialized) {
      return;
    }
    _localController?.pause();
  }

  void _localLoop() {
    if (_localController == null || !_localController!.value.isInitialized) {
      return;
    }
    _localController?.setLooping(!_localController!.value.isLooping);
  }
}
