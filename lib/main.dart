import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:carousel_slider/carousel_slider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TIKTOK',
      debugShowCheckedModeBanner: false,
      home: bouttonNavigationBar(),
    );
  }
}

// ignore: camel_case_types
class bouttonNavigationBar extends StatefulWidget {
  const bouttonNavigationBar({super.key});
  @override
  State<bouttonNavigationBar> createState() => _bouttonNavigationBarState();
}

// ignore: camel_case_types
class _bouttonNavigationBarState extends State<bouttonNavigationBar> {
  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: HomePage(),
      bottomNavigationBar: NavigationBar(
        // labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: [
          NavigationDestination(icon: Icon(Icons.home), label: 'Accueil'),
          NavigationDestination(icon: Icon(Icons.people), label: 'Ami(e)s'),
          NavigationDestination(
            icon: Image.asset('assets/images/tiktokadd.png', height: 27),
            label: '',
          ),
          NavigationDestination(icon: Icon(Icons.chat), label: 'Messages'),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: Colors.transparent,
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final List<Map> tiktokMap = [
    {"video": "assets/video/video1.mp4"},
    {"video": "assets/video/video2.mp4"},
    {"video": "assets/video/video3.mp4"},
    {"video": "assets/video/video4.mp4"},
    {"video": "assets/video/video5.mp4"},
    {"video": "assets/video/video6.mp4"},
    {"video": "assets/video/video7.mp4"},
    {"video": "assets/video/video8.mp4"},
  ];
  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      items: tiktokMap.map((item) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              child: Stack(
                children: [
                  VideoWidget(videoUrl: item["video"]),
                  PostContent(),
                ],
              ),
            );
          },
        );
      }).toList(),
      options: CarouselOptions(
        scrollDirection: Axis.vertical,
        viewportFraction: 1.0,
        height: double.infinity,
      ),
    );
  }
}

class VideoWidget extends StatefulWidget {
  String videoUrl;
  VideoWidget({super.key, required this.videoUrl});
  @override
  State<VideoWidget> createState() => _VideoState();
}

class _VideoState extends State<VideoWidget> {
  late VideoPlayerController _controller;
  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(
      widget.videoUrl,
      // videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
    );
    _controller.initialize().then((_) {
      _controller.play();
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return VideoPlayer(_controller);
  }
}

class PostContent extends StatefulWidget {
  const PostContent({super.key});

  @override
  State<PostContent> createState() => _PostContentState();
}

class _PostContentState extends State<PostContent> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 100,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            
            children: [
              
              Icon(Icons.live_tv, color: Colors.white,),
              Container(
                height: 50,
                padding: EdgeInsets.all(40,)),
              Text('Following', style: TextStyle(color: const Color.fromARGB(255, 214, 207, 207),fontWeight: FontWeight.w600)),
              Container(
                height: 50,
                padding: EdgeInsets.all(10,)),
              Text('For you', style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600)),
              Container(
                height: 50,
                padding: EdgeInsets.all(40,)),
              Icon( Icons.search,color: Colors.white,size: 30,)
            ],

          ),
          ),
          Expanded(
            child: Container(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('SERIE TIME',style: TextStyle(color: Colors.white,fontWeight: FontWeight.w800),),
                        Text('#tiktoksenegal #amourirbrise',style: TextStyle(color: Colors.white,),),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Icon( Icons.music_note,color: Colors.white,),
                            Text('son original - Serietime4',style: TextStyle(color: Colors.white,),),
                          ])
                        
                      ]
                   )
                  ),
                  Container(
                  width: 100,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SizedBox(
                        height: 50,
                              // color: Colors.white,
                              child: Icon( Icons.favorite,color: Colors.red,),
                      ),
                      SizedBox(
                        height: 50,
                        child: Icon( Icons.favorite_border,color: Colors.white,),
                      ),
                      SizedBox(
                        height: 50,
                        child: Icon( Icons.comment_outlined,color: Colors.white,),
                      ),
                      SizedBox(
                        height: 50,
                        child: Icon( Icons.bookmark_border,color: Colors.white,),
                      ),
                      SizedBox(
                        height: 50,
                        child: Icon( Icons.send,color: Colors.white,),
                      ),
                      SizedBox(
                        height: 50,
                        child: Icon( Icons.more_horiz,color: Colors.white,),
                      ),
                    ],
                  ),
                  )
                ],
              ),
            ),
          )
      ]
    );
  }
}
