import 'package:equatable/equatable.dart';

class SoundModel extends Equatable {
  final String soudname;
  final String soudGif;
  final String soundId;
  final String soundAsset;
  final String soundBackground;

  const SoundModel(
      {required this.soudname,
      required this.soudGif,
      required this.soundId,
      required this.soundAsset,
      required this.soundBackground});

  @override
  List<Object?> get props => [soudname, soundBackground, soundId];
}
