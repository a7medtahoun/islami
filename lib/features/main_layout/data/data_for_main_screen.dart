import 'package:flutter/material.dart';
import 'package:islam_app/core/app_constants.dart';
import 'package:islam_app/features/hadethScreen/presentation/hadeth_screen.dart';
import 'package:islam_app/features/quran/presentation/quran_view.dart';
import 'package:islam_app/features/radioScreen/presentation/radio_screen.dart';
import 'package:islam_app/features/sebhaScreen/presentation/sebha_screen.dart';
import 'package:islam_app/features/souraDetailsScreen/presentation/soura_details_screen.dart';
import 'package:islam_app/features/timeScreen/presentation/time_screen.dart';

class DataForMainScreen {
  static List<Widget> pages = [
    QuranView(),
    SebhaScreen(),
    HadethScreen(),
    RadioScreen(),
    SouraDetailsScreen(),
    TimeScreen(),
  ];

  static List<String> backGroundImages = [
    AppConstants.quranBg,
    AppConstants.hadithBg,
    AppConstants.sebhaBg,
    AppConstants.radio,
    AppConstants.moreBg,
  ];
}
