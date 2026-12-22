import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islam_app/core/app_colors.dart';
import 'package:islam_app/core/app_constants.dart';
import 'package:islam_app/features/main_layout/data/data_for_main_screen.dart';
import 'package:islam_app/features/main_layout/widgets/active_Icon_widget.dart';
import 'package:islam_app/features/main_layout/widgets/icon_widget.dart';
import 'package:islam_app/features/quran/presentation/quran_view.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fitHeight,
          image: AssetImage(DataForMainScreen.backGroundImages[currentIndex]),
        ),
      ),
      child: Scaffold(
        backgroundColor: const Color.fromARGB(120, 0, 0, 0),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.primaryColor,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.black,
          currentIndex: currentIndex,
          onTap: (i) => setState(() => currentIndex = i),
          items: [
            BottomNavigationBarItem(
              icon: IconWidget(icon: AppConstants.icQuran),
              activeIcon: ActiveIconWidget(icon: AppConstants.icQuran),
              label: 'Quran',
            ),

            BottomNavigationBarItem(
              icon: IconWidget(icon: AppConstants.icHadeth),
              activeIcon: ActiveIconWidget(icon: AppConstants.icHadeth),
              label: 'Hadeth',
            ),
            BottomNavigationBarItem(
              icon: IconWidget(icon: AppConstants.icSebha),
              activeIcon: ActiveIconWidget(icon: AppConstants.icSebha),
              label: 'Sebha',
            ),
            BottomNavigationBarItem(
              icon: IconWidget(icon: AppConstants.icRadio),
              activeIcon: ActiveIconWidget(icon: AppConstants.icRadio),
              label: 'Radio',
            ),
            BottomNavigationBarItem(
              icon: IconWidget(icon: AppConstants.icTime),
              activeIcon: ActiveIconWidget(icon: AppConstants.icTime),
              label: 'Time',
            ),
          ],
        ),
        body: SafeArea(
          child: Stack(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/islami_img.png', width: 299.w),
                ],
              ),
             DataForMainScreen.pages[currentIndex]
              ,
            ],
          ),
        ),
      ),
    );
  }
}
