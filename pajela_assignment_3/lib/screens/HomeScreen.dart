import 'package:flutter/material.dart';
import 'package:image_color_builder/image_color_builder.dart';
import 'package:pajela_assignment_3/data/listofsongs.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentPageIndex = 0;
  bool? isImageColorBright;
  int currentSongIndex = 0;

  void setAssetAudio(String path) {
    var provider = Provider.of<Audio>(context, listen: false);
    provider.setAudioAsset(path);
  }

  void play() {
    var provider = Provider.of<Audio>(context, listen: false);
    provider.play();
  }

  void nextOrPrevious(int index, int next) {
    var provider = Provider.of<Audio>(context, listen: false);
    var provider2 = Provider.of<Songs>(context, listen: false);
    if (next == 1) {
      if (index + 1 >= provider2.items.length) {
        index = 0;
      } else {
        index++;
      }
    } else {
      if (index - 1 < 0) {
        index = provider2.items.length - 1;
      } else {
        index--;
      }
    }
    var s = provider2.items[index];
    provider.nextSong(s);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        title: Text('Audio App'),
        elevation: 5,
      ),

      backgroundColor: Colors.black,
      bottomNavigationBar: NavigationBar(
        indicatorColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        onDestinationSelected: (int index) {
          setState(() {
            currentPageIndex = index;
          });
        },
        selectedIndex: currentPageIndex,
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home, color: Colors.white),
            label: 'Home',
            selectedIcon: Icon(Icons.home, color: Colors.white),
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_rounded, color: Colors.white),
            label: 'Favourites',
            selectedIcon: Icon(Icons.favorite_rounded, color: Colors.white),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Consumer<Songs>(
                builder: (context, songs, child) {
                  final diplsy = currentPageIndex == 0
                      ? songs.items
                      : songs.items.where((song) => song.isfav).toList();
                  return Expanded(
                    child: ListView.builder(
                      itemCount: diplsy.length,
                      itemBuilder: (BuildContext context, int index) {
                        var song = diplsy[index];
                        return Consumer<Audio>(
                          builder: (context, audio, child) {
                            bool isCurrentPlaying =
                                audio.currentPath == song.imagePath;
                            bool isPlaying =
                                isCurrentPlaying && audio.playing.playing;
                            return ImageColorBuilder(
                              url: song.imagePath,
                              builder: (context, image, imageColor) {
                                isImageColorBright = false;
                                if (imageColor != null) {
                                  isImageColorBright =
                                      imageColor.computeLuminance() >= 0.5
                                      ? true
                                      : false;
                                }
                                return Card(
                                  color: imageColor,
                                  child: ListTile(
                                    contentPadding: .symmetric(horizontal: 5),
                                    onTap: () {
                                      if (audio.currentPath == song.path) {
                                        audio.play();
                                        currentSongIndex = index;
                                      } else {
                                        audio.setAudioAsset(song.path);
                                        currentSongIndex = index;
                                      }
                                    },
                                    leading: AspectRatio(
                                      aspectRatio: 2 / 1,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.asset(song.imagePath!),
                                      ),
                                    ),
                                    title: Text(
                                      song.title,
                                      style: TextStyle(
                                        color: isImageColorBright!
                                            ? Colors.black
                                            : Colors.white,
                                      ),
                                    ),
                                    subtitle: Text(
                                      song.author,
                                      style: TextStyle(
                                        color: isImageColorBright!
                                            ? Colors.black
                                            : Colors.white,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  );
                },
              ),
              Consumer2<Audio, Songs>(
                builder: (context, audio, songs, child) {
                  if (audio.currentPath == null) {
                    return SizedBox(height: 1);
                  }
                  currentSongIndex = songs.items.indexWhere(
                    (song) => song.path == audio.currentPath,
                  );
                  final song = songs.items.firstWhere(
                    (element) => element.path == audio.currentPath,
                  );
                  return ImageColorBuilder(
                    url: song.imagePath,
                    builder: (context, image, imageColor) {
                      bool localIsBright = false;
                      if (imageColor != null) {
                        localIsBright = imageColor.computeLuminance() >= 0.5;
                      }
                      return Card(
                        color: imageColor,
                        child: ListTile(
                          contentPadding: EdgeInsets.symmetric(horizontal: 5),
                          onTap: () {},
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(song.imagePath!),
                          ),
                          title: Text(
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            song.title,
                            style: TextStyle(
                              color: localIsBright
                                  ? Colors.black
                                  : Colors.white,
                            ),
                          ),
                          subtitle: Text(
                            song.author,
                            style: TextStyle(
                              color: localIsBright
                                  ? Colors.black
                                  : Colors.white,
                            ),
                          ),
                          trailing: Row(
                            mainAxisAlignment: .end,
                            mainAxisSize: .min,
                            children: [
                              IconButton(
                                visualDensity: VisualDensity(
                                  horizontal: -4,
                                  vertical: -4,
                                ),
                                padding: .zero,
                                constraints: BoxConstraints(),
                                onPressed: () {
                                  togglefav(song);
                                },
                                icon: song.isfav == true
                                    ? Icon(
                                        Icons.favorite,
                                        size: 20,
                                        color: localIsBright
                                            ? Colors.black
                                            : Colors.white,
                                      )
                                    : Icon(
                                        Icons.favorite_outline,
                                        size: 20,
                                        color: localIsBright
                                            ? Colors.black
                                            : Colors.white,
                                      ),
                              ),
                              IconButton(
                                visualDensity: VisualDensity(
                                  horizontal: -4,
                                  vertical: -4,
                                ),
                                padding: .zero,
                                constraints: BoxConstraints(),
                                onPressed: () {
                                  nextOrPrevious(currentSongIndex, 0);
                                },
                                icon: Icon(
                                  Icons.skip_previous,
                                  size: 20,
                                  color: localIsBright
                                      ? Colors.black
                                      : Colors.white,
                                ),
                              ),
                              IconButton(
                                visualDensity: VisualDensity(
                                  horizontal: -4,
                                  vertical: -4,
                                ),
                                padding: .zero,
                                constraints: BoxConstraints(),
                                onPressed: audio.play,
                                icon: audio.playing.playing
                                    ? Icon(
                                        Icons.pause,
                                        size: 20,
                                        color: localIsBright
                                            ? Colors.black
                                            : Colors.white,
                                      )
                                    : Icon(
                                        Icons.play_arrow,
                                        size: 20,
                                        color: localIsBright
                                            ? Colors.black
                                            : Colors.white,
                                      ),
                              ),
                              IconButton(
                                visualDensity: VisualDensity(
                                  horizontal: -4,
                                  vertical: -4,
                                ),
                                padding: .zero,
                                constraints: BoxConstraints(),
                                onPressed: () {
                                  nextOrPrevious(currentSongIndex, 1);
                                },
                                icon: Icon(
                                  Icons.skip_next,
                                  size: 20,
                                  color: localIsBright
                                      ? Colors.black
                                      : Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void togglefav(Song song) {
    var provider = Provider.of<Songs>(context, listen: false);
    provider.toggleIsFav(song);
  }
}
