import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class Song {
  late String title;
  late String path;
  late String author;
  late String? imagePath;
  late bool isfav;

  Song({
    required this.title,
    required this.path,
    required this.author,
    this.imagePath,
    this.isfav = false,
  });
}

class Songs extends ChangeNotifier {
  final List<Song> _ListOfSongs = [
    Song(
      title: "A Hole Opened Up In My Heart",
      path: "assets/audios/ヨルシカ - 心に穴が空いた (Music Video).mp3",
      author: "Yorushika",
      imagePath: "assets/images/test.jpeg",
    ),
    Song(
      title: "Deep Indigo",
      path: "assets/audios/ヨルシカ - 藍二乗 (Music Video).mp3",
      author: "Yorushika",
      imagePath: "assets/images/test3.jpeg",
    ),
    Song(
      title: "Bad Apple!!",
      path: "assets/audios/東方Bad Apple!! ＰＶ影絵.mp3",
      author: "Nomiko",
      imagePath: "assets/images/test5.png",
    ),

    Song(
      title: "Fake Fake Psychotropic",
      path:
          "assets/audios/Gumi - A Fake, Fake, Psychotropic (マネマネサイコトロピック).mp3",
      author: "Gumi",
      imagePath: "assets/images/test4.jpeg",
    ),

    Song(
      title: "Life Hates Us Now (Cover)",
      path: "assets/audios/命に嫌われているまふまふ歌ってみた.mp3",
      author: "Mafu Mafu",
      imagePath: "assets/images/test2.jpeg",
    ),
  ];

  List<Song> get items => _ListOfSongs;

  void toggleIsFav(Song song) {
    var s = _ListOfSongs.firstWhere((element) => element.title == song.title);
    s.isfav = !s.isfav;
    notifyListeners();
  }
}

class Audio extends ChangeNotifier {
  final AudioPlayer _player = AudioPlayer();

  Audio() {
    _player.playingStream.listen((data) {
      notifyListeners();
    });
  }

  String? _currentPath;
  var _dataForPlayer;
  AudioPlayer get playing => _player;
  String? get currentPath => _currentPath;

  Future<void> setAudioAsset(String path) async {
    if (_currentPath == path) {
      play();
      notifyListeners();
      return;
    } else {
      _currentPath = path;
      await _player.setAsset(path);
      await _player.play();
    }

    notifyListeners();
  }

  void play() {
    if (!_player.playing) {
      _player.play();
    } else {
      _player.pause();
    }
    notifyListeners();
  }

  void nextSong(Song song) async {
    await _player.stop();
    setAudioAsset(song.path);
    await _player.play();
    notifyListeners();
  }
}

class Chewie extends ChangeNotifier {}
