import 'package:flutter/material.dart';
import 'audio_manager.dart';

class AudioPlayerScreen extends StatefulWidget {
  const AudioPlayerScreen({super.key});

  @override
  State<AudioPlayerScreen> createState() => _AudioPlayerScreenState();
}

class _AudioPlayerScreenState extends State<AudioPlayerScreen> {
  final AudioManager _audioManager = AudioManager();

  @override
  void initState() {
    super.initState();
    _audioManager.initAudio();
    _audioManager.addListeners(() {
      setState(() {

      });
    },);
  }

  @override
  void dispose() {
    _audioManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Audio Player"),
          actions: [
            IconButton(
              icon: const Icon(Icons.folder_open),
              onPressed: _audioManager.pickAndPlayAudio,
            ),
            IconButton(
              icon: Icon(_audioManager.isDownloading ? Icons.downloading : Icons.download),
              onPressed: _audioManager.isDownloading ? null : _audioManager.downloadAudio,
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              _audioManager.currentSong == null
                  ? Image.network(
                "https://s.yimg.com/fz/api/res/1.2/WJ_0dTjEPGhjzL2msrLx_w--~C/YXBwaWQ9c3JjaGRkO2ZpPWZpdDtoPTEzMDtxPTgwO3c9MTMw/https://s.yimg.com/zb/imgv1/1acf9a94-402a-3329-884c-c8e59dfdf556/t_500x300",
                width: 300,
                height: 300,
                fit: BoxFit.cover,
              )
                  : Text(
                _audioManager.currentSong!,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              Slider(
                min: 0,
                max: _audioManager.duration.inSeconds.toDouble(),
                value: _audioManager.position.inSeconds.toDouble(),
                onChanged: (value) async {
                  await _audioManager.seekAudio(value);
                },
              ),

              const Text("Volume"),
              Slider(
                min: 0,
                max: 1,
                value: _audioManager.volume,
                onChanged: (value) {
                  _audioManager.setVolume(value);
                },
              ),

              if (_audioManager.isDownloading)
                Column(
                  children: [
                    const SizedBox(height: 10),
                    LinearProgressIndicator(value: _audioManager.downloadProgress / 100, color: Colors.red),
                    Text("${_audioManager.downloadProgress.toStringAsFixed(1)}% Downloaded"),
                  ],
                ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.replay_10),
                    iconSize: 36,
                    onPressed: () async {
                      await _audioManager.rewind();
                    },
                  ),
                  IconButton(onPressed: () {}, icon: const Icon(Icons.skip_previous, size: 30)),
                  IconButton(
                    onPressed: _audioManager.togglePlayPause,
                    icon: Icon(_audioManager.isPlaying ? Icons.pause : Icons.play_arrow, size: 50),
                  ),
                  IconButton(onPressed: () {}, icon: const Icon(Icons.skip_next, size: 30)),
                  IconButton(
                    icon: const Icon(Icons.forward_10),
                    iconSize: 36,
                    onPressed: () async {
                      await _audioManager.forward();
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
