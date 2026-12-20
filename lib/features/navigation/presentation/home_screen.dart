import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islam_app/core/app_colors.dart';
import 'package:islam_app/features/quran/presentation/quran_view.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  List<Widget> pages = [
    QuranView(),

    Center(child: Text('hadeth')),
    Center(child: Text('sebha')),
    Center(child: Text('radio')),
    Center(child: Text('time')),
  ];
  List<String> backGroundImages = [
    'assets/images/quran_bg.png',

    'assets/images/hadith_bg.png',
    'assets/images/sebha_bg.png',
    'assets/images/radio_bg.png',
    'assets/images/more_bg.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // scale: ,

        image: DecorationImage(
          fit: BoxFit.fitHeight,

          image: AssetImage(backGroundImages[currentIndex]),
        ),
      ),
      child: Scaffold(
        backgroundColor: const Color.fromARGB(120, 0, 0, 0),

        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: AppColors.primaryColor,
          type: BottomNavigationBarType.fixed,
          currentIndex: currentIndex,
          onTap: (value) {
            currentIndex = value;
            setState(() {});
            log(value.toString());
          },
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset('assets/icons/quran.svg'),
              activeIcon: SvgPicture.asset('assets/icons/quran.svg'),
              label: 'Quran',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset('assets/icons/ic_hadeth.svg'),
              label: 'hadeth',
              activeIcon: SvgPicture.asset(
                'assets/icons/ic_hadeth.svg',
                color: AppColors.whiteColor,
              ),
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset('assets/icons/ic_sebha.svg'),
              label: 'sebha',
              activeIcon: SvgPicture.asset(
                'assets/icons/ic_sebha.svg',
                color: AppColors.whiteColor,
              ),
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset('assets/icons/ic_radio.svg'),
              label: 'radio',
              activeIcon: SvgPicture.asset('assets/icons/ic_radio.svg'),
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset('assets/icons/ic_time.svg'),
              label: 'time',
            ),
          ],
        ),
        body: Stack(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/islami_img.png', width: 299.w),
              ],
            ),
            pages[currentIndex],
          ],
        ),
      ),
    );
  }
}
