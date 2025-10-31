import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gif_view/gif_view.dart';
import 'package:purecalm/models/soud_model.dart';
import 'package:purecalm/widgets/custom_text.dart';


class SoundView extends StatefulWidget {
  const SoundView({super.key, required this.sound});
  final SoundModel sound;
  @override
  State<SoundView> createState() => _SoundViewState();
}

class _SoundViewState extends State<SoundView> {
  bool isPlaying = false;
  final AudioPlayer _audioPlayer = AudioPlayer();
  Duration selectedDuration = Duration(minutes: 2);
  Timer? _timer;
  int timeLeftInSeconds = 0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _startPlaying();
  }

  Future<void> _playSound() async {
    await _audioPlayer.play(AssetSource(widget.sound.soundAsset));

    // Listen for when the audio completes and replay it if the timer is still running
    _audioPlayer.onPlayerComplete.listen((event) {
      if (timeLeftInSeconds > 0) {
        _playSound(); // Replay the sound
      }
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _startPlaying() async {
    try {
      setState(() {
        timeLeftInSeconds = selectedDuration.inSeconds;
      });

      await _playSound();

      setState(() {
        isPlaying = true;
      });

      // Start the timer to count down the time
      _timer = Timer.periodic(Duration(seconds: 1), (timer) {
        setState(() {
          timeLeftInSeconds -= 1;
        });

        // Stop the sound and timer when the duration ends
        if (timeLeftInSeconds <= 0) {
          _audioPlayer.stop();
          _timer?.cancel();
          setState(() {
            isPlaying = false;
          });
        }
      });
    } catch (e) {
      print('Error playing audio: $e');
    }
  }

  Future<void> _stopPlaying() async {
    await _audioPlayer.stop();
    _timer?.cancel();
    setState(() {
      isPlaying = false;
      timeLeftInSeconds = 0;
    });
  }

  String _formatTimeLeft() {
    int minutes = timeLeftInSeconds ~/ 60;
    int seconds = timeLeftInSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
        body: Stack(
      children: [
        GifView.asset(
          widget.sound.soudGif,
          height: size.height,
          width: size.width,
          fit: BoxFit.cover,
        ),
        Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(
                  text: 'Listen To ${widget.sound.soudname}',
                  size: 27.h,
                  maxline: 3,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange),
              SizedBox(
                height: 50,
              ),
              TextButton(
                  onPressed: isPlaying == true ? _stopPlaying : _startPlaying,
                  child: isPlaying == true
                      ? Icon(
                          Icons.pause_circle,
                          size: 80,
                          color: Colors.white,
                        )
                      : Icon(
                          Icons.play_circle,
                          size: 80,
                          color: Colors.white,
                        )),
              SizedBox(
                height: 60,
              ),
              CustomText(
                text: isPlaying ? _formatTimeLeft() : '',
                size: 30,
                color: Colors.white,
              ),
              SizedBox(
                height: 30,
              ),
              TextButton(
                  onPressed: () {
                    showmodalduration(
                      context,
                      size,
                    );
                  },
                  child: CustomText(
                    text: '${selectedDuration.inMinutes} Min',
                    size: 28,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ))
            ],
          ),
        ),
        Positioned(
            top: 50,
            left: 30,
            child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                  _audioPlayer.dispose();
                },
                icon: Icon(
                  Icons.arrow_back_rounded,
                  color: Colors.orange,
                  weight: 2,
                  size: 32.h,
                )))
      ],
    ));
  }

  List<Duration> soudDuration = [
    Duration(minutes: 15),
    Duration(minutes: 30),
    Duration(minutes: 45),
    Duration(minutes: 60),
    Duration(hours: 1),
    Duration(hours: 2)
  ];

  showmodalduration(
    BuildContext context,
    Size size,
  ) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Wrap(alignment: WrapAlignment.center, children: [
        SizedBox(
          height: size.height / 1.3,
          width: size.width,
          child: ListView.builder(
            itemCount: soudDuration.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _timer!.cancel();
                    Navigator.pop(context);
                    selectedDuration = soudDuration[index];
                    _startPlaying();
                  });
                },
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    child: CustomText(
                      text: soudDuration[index].inMinutes <= 60
                          ? '${soudDuration[index].inMinutes}Minutes'
                          : '${soudDuration[index].inHours}Hour',
                      color: Colors.white,
                      size: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
            shrinkWrap: true,
          ),
        )
      ]),
    );
  }
}
