import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:purecalm/config/conastance.dart';
import 'package:purecalm/nav_bloc/navigation_cubit.dart';


class BottomNavigationView extends StatelessWidget {
  const BottomNavigationView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, int>(
      builder: (context, state) {
        return BottomNavigationBar(
            currentIndex: state,
            backgroundColor: navcolor,
            onTap: (int index) {
              context.read<NavigationCubit>().changeNavIndex(index);
            },
            items: [
              BottomNavigationBarItem(
                backgroundColor: backgoudcolor,
                label: 'Home',
                icon: SvgPicture.asset(
                  'assets/icon1.svg',
                  height: 30,
                  width: 30,
                ),
              ),
              BottomNavigationBarItem(
                label: 'Settings',
                icon: SvgPicture.asset(
                  'assets/icon2.svg',
                  height: 30,
                  width: 30,
                ),
              ),
            ]);
      },
    );
  }
}
