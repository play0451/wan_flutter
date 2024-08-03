import 'dart:math';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:just_audio/just_audio.dart';
import 'package:wan_flutter/generated/assets.dart';
import 'package:wan_flutter/utils/logger.dart';

class LabAudioPlayerPage extends StatefulWidget {
  const LabAudioPlayerPage({super.key});

  @override
  State<LabAudioPlayerPage> createState() => _LabAudioPlayerPageState();
}

class _LabAudioPlayerPageState extends State<LabAudioPlayerPage>
    with WidgetsBindingObserver {
  final AudioPlayer _netPlayer = AudioPlayer();
  final AudioPlayer _localPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _init();
  }

  void _init() async {
    // Inform the operating system of our app's audio attributes etc.
    // We pick a reasonable default for an app that plays speech.
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.music());
    _initNetPlayer();
    _initLocalPlayer();
  }

  void _initNetPlayer() async {
    try {
      _netPlayer.setAudioSource(AudioSource.uri(Uri.parse(
          "https://s3.amazonaws.com/scifri-episodes/scifri20181123-episode.mp3")));
      _netPlayer.playbackEventStream.listen((event) {},
          onError: (Object e, StackTrace stackTrace) {
        logger.e('A network stream error occurred: $e');
      });
    } on PlayerException catch (e) {
      logger.e("Error loading network audio source: $e");
    }
  }

  void _initLocalPlayer() async {
    try {
      _localPlayer.setAudioSource(AudioSource.asset(Assets.assetsMusic));
      _localPlayer.playbackEventStream.listen((event) {},
          onError: (Object e, StackTrace stackTrace) {
        logger.e('A network stream error occurred: $e');
      });
    } on PlayerException catch (e) {
      logger.e("Error loading assets audio source: $e");
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    logger.d("app life cycle state=$state");
    if (state == AppLifecycleState.paused) {
      _netPlayer.stop();
      _localPlayer.stop();
    }
  }

  @override
  void dispose() {
    _netPlayer.dispose();
    _localPlayer.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("音频播放器"),
      ),
      body: Column(
        children: [
          Text(
            "在线音频",
            style: Theme.of(context).textTheme.titleLarge,
          ),
          StreamBuilder(
              stream: _netPlayer.positionStream,
              builder: (ctx, snapshot) {
                Duration? totalDuration = _netPlayer.duration;
                double progress = 0;
                if (totalDuration != null) {
                  progress = min(
                      (snapshot.data?.inMilliseconds.toDouble() ?? 0.0) /
                          totalDuration.inMilliseconds.toDouble(),
                      1.0);
                }
                return LinearProgressIndicator(
                  value: progress,
                );
              }),
          StreamBuilder(
              stream: _netPlayer.playerStateStream,
              builder: (ctx, snapshot) {
                PlayerState? state = snapshot.data;
                bool isPlaying = state?.playing ?? false;
                ProcessingState processingState =
                    state?.processingState ?? ProcessingState.idle;
                if (processingState == ProcessingState.loading ||
                    processingState == ProcessingState.buffering) {
                  return Container(
                    margin: const EdgeInsets.all(8.0),
                    width: 64.0,
                    height: 64.0,
                    child: const CircularProgressIndicator(),
                  );
                } else if (!isPlaying) {
                  return IconButton(
                    icon: const Icon(Icons.play_arrow),
                    iconSize: 64.0,
                    onPressed: _netPlayer.play,
                  );
                } else if (processingState != ProcessingState.completed) {
                  return IconButton(
                    icon: const Icon(Icons.pause),
                    iconSize: 64.0,
                    onPressed: _netPlayer.pause,
                  );
                } else {
                  return IconButton(
                    icon: const Icon(Icons.replay),
                    iconSize: 64.0,
                    onPressed: () => _netPlayer.seek(Duration.zero),
                  );
                }
              }),
          SizedBox(
            height: 10.w,
          ),
          Text(
            "Assets音频",
            style: Theme.of(context).textTheme.titleLarge,
          ),
          StreamBuilder(
              stream: _localPlayer.positionStream,
              builder: (ctx, snapshot) {
                Duration? totalDuration = _localPlayer.duration;
                double progress = 0;
                if (totalDuration != null) {
                  progress = min(
                      (snapshot.data?.inMilliseconds.toDouble() ?? 0.0) /
                          totalDuration.inMilliseconds.toDouble(),
                      1.0);
                }
                return LinearProgressIndicator(
                  value: progress,
                );
              }),
          StreamBuilder(
              stream: _localPlayer.playerStateStream,
              builder: (ctx, snapshot) {
                PlayerState? state = snapshot.data;
                bool isPlaying = state?.playing ?? false;
                ProcessingState processingState =
                    state?.processingState ?? ProcessingState.idle;
                if (processingState == ProcessingState.loading ||
                    processingState == ProcessingState.buffering) {
                  return Container(
                    margin: const EdgeInsets.all(8.0),
                    width: 64.0,
                    height: 64.0,
                    child: const CircularProgressIndicator(),
                  );
                } else if (!isPlaying) {
                  return IconButton(
                    icon: const Icon(Icons.play_arrow),
                    iconSize: 64.0,
                    onPressed: _localPlayer.play,
                  );
                } else if (processingState != ProcessingState.completed) {
                  return IconButton(
                    icon: const Icon(Icons.pause),
                    iconSize: 64.0,
                    onPressed: _localPlayer.pause,
                  );
                } else {
                  return IconButton(
                    icon: const Icon(Icons.replay),
                    iconSize: 64.0,
                    onPressed: () => _localPlayer.seek(Duration.zero),
                  );
                }
              })
        ],
      ),
    );
  }
}
