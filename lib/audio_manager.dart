import 'dart:io';
import 'package:audio_session/audio_session.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class AudioManager {
  final AudioPlayer _player = AudioPlayer();
  bool isPlaying = false;
  Duration duration = Duration.zero;
  Duration position = Duration.zero;
  double volume = 1.0;
  String? currentSong;
  String audioUrl = "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3";
  bool isDownloading = false;
  double downloadProgress = 0.0;

  Future<void> initAudio() async {
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.speech());
    await _player.setUrl(audioUrl);
  }

  void addListeners(VoidCallback setStateCallback) {
    _player.durationStream.listen((newDuration) {
      duration = newDuration ?? Duration.zero;
      setStateCallback();
    });

    _player.positionStream.listen((newPosition) {
      position = newPosition;
      setStateCallback();
    });

    _player.playerStateStream.listen((state) {
      isPlaying = state.playing;
      setStateCallback();
    });
  }

  Future<void> pickAndPlayAudio() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.audio);
    if (result != null && result.files.single.path != null) {
      final filePath = result.files.single.path!;
      await _player.setFilePath(filePath);
      currentSong = filePath.split('/').last;
      await _player.play();
    }
  }

  Future<void> downloadAudio() async {
    isDownloading = true;
    downloadProgress = 0.0;

    try {
      if (await Permission.storage.request().isGranted) {
        Directory? directory;
        if (Platform.isAndroid) {
          directory = Directory('/storage/emulated/0/Download');
        } else {
          directory = await getApplicationDocumentsDirectory();
        }

        String savePath = '${directory.path}/Downloaded_audio.mp3';

        Response response = await Dio().download(
          audioUrl,
          savePath,
          onReceiveProgress: (received, total) {
            if (total != -1) {
              downloadProgress = (received / total * 100);
            }
          },
        );

        if (response.statusCode == 200) {
          print("Download Complete: $savePath");
        }
      } else {
        print("Permission Denied");
      }
    } catch (e) {
      print("Download Failed: $e");
    } finally {
      isDownloading = false;
    }
  }

  Future<void> togglePlayPause() async {
    if (isPlaying) {
      await _player.pause();
    } else {
      await _player.play();
    }
  }

  Future<void> seekAudio(double value) async {
    await _player.seek(Duration(seconds: value.toInt()));
  }

  void setVolume(double value) {
    volume = value;
    _player.setVolume(value);
  }

  Future<void> rewind() async {
    await _player.seek(position - const Duration(seconds: 10));
  }

  Future<void> forward() async {
    await _player.seek(position + const Duration(seconds: 10));
  }

  void dispose() {
    _player.dispose();
  }
}
