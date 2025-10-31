
import 'package:purecalm/models/soud_model.dart';
import 'package:uuid/uuid.dart';

class SoundStore {
  List<SoundModel> get sounds => _sounds;

  final List<SoundModel> _sounds = [
    SoundModel(
        soudname: 'Rain',
        soudGif: 'assets/gifs/rain4.gif',
        soundBackground: 'assets/images/rainB.jpg',
        soundId: const Uuid().v4(),
        soundAsset: 'sounds/rain.mp3'),
    SoundModel(
        soudGif: 'assets/gifs/ocean.gif',
        soudname: 'Ocean Waves',
        soundBackground: 'assets/images/oceanB.jpg',
        soundId: const Uuid().v4(),
        soundAsset: 'sounds/ocean.mp3'),
    SoundModel(
        soudGif: 'assets/gifs/forest-bird.gif',
        soudname: 'Forest Bird',
        soundBackground: 'assets/images/forest_birdB.jpg',
        soundId: const Uuid().v4(),
        soundAsset: 'sounds/forest-bird.mp3'),
    SoundModel(
        soudGif: 'assets/gifs/bamboo-water.gif',
        soudname: 'Water Dopet',
        soundBackground: 'assets/images/bambo_waterB.jpg',
        soundId: const Uuid().v4(),
        soundAsset: 'sounds/bamboo-water.mp3'),
    SoundModel(
        soudGif: 'assets/gifs/wind-chimes.gif',
        soudname: 'Wind Chimes',
        soundBackground: 'assets/images/wind_chimesB.jpg',
        soundId: const Uuid().v4(),
        soundAsset: 'sounds/wind-chimes.mp3'),
    SoundModel(
        soudGif: 'assets/gifs/train.gif',
        soudname: 'Train',
        soundBackground: 'assets/images/trainB.jpg',
        soundId: const Uuid().v4(),
        soundAsset: 'sounds/train.mp3'),
    SoundModel(
        soudGif: 'assets/gifs/Fireplace-Crackling.gif',
        soudname: 'Fireplace',
        soundBackground: 'assets/images/fireplace_cracklingB.jpg',
        soundId: const Uuid().v4(),
        soundAsset: 'sounds/Fireplace-Crackling.mp3'),
    SoundModel(
        soudGif: 'assets/gifs/river.gif',
        soudname: 'Calm River',
        soundBackground: 'assets/images/calm_riverB.jpg',
        soundId: const Uuid().v4(),
        soundAsset: 'sounds/river.mp3'),
  ];
}
