import 'package:flutter/material.dart';
import 'package:purecalm/config/conastance.dart';
import 'package:purecalm/view/souds_List_View.dart';


class HomeView extends StatelessWidget {
  HomeView({super.key});
  final List<Widget> screns = [
    SoundList(),
    const Center(
      child: Text('page2'),
    )
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBody: true, backgroundColor: backgoudcolor, body: SoundList());
  }
}
