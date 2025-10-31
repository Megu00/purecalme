import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:purecalm/models/soud_model.dart';
import 'package:purecalm/servises/sound_store.dart';
import 'package:purecalm/view/sound_view.dart';
import 'package:purecalm/widgets/custom_text.dart';


class SoundList extends StatefulWidget {
  const SoundList({super.key});

  @override
  State<SoundList> createState() => _SoundListState();
}

class _SoundListState extends State<SoundList> {
  final SoundStore _soundStore = SoundStore();

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 45.h,
          ),
          CustomText(
            text: 'Listen And Relax',
            size: 24.h,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          SizedBox(
            height: size.height - 70.h,
            width: size.width,
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // Number of columns
                childAspectRatio: 0.8.h, // Adjust for aspect ratio
                mainAxisSpacing: 3.h, // Space between rows
                crossAxisSpacing: 3.w,
              ),
              itemCount: _soundStore.sounds.length,
              itemBuilder: (context, index) {
                final SoundModel sound = _soundStore.sounds[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) {
                        return SoundView(sound: sound);
                      },
                    ));
                  },
                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(vertical: 8.h),
                        height: 135.h,
                        width: 135.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                              image: AssetImage(sound.soundBackground),
                              fit: BoxFit.cover),
                        ),
                      ),
                      CustomText(
                        text: sound.soudname,
                        color: Colors.white,
                        size: 20.h,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
