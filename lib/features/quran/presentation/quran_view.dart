import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islam_app/core/app_colors.dart';

class QuranView extends StatelessWidget {
  QuranView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 20.w),
      child: Column(
        children: [
          SizedBox(height: 192.h),
          Padding(
            padding: EdgeInsets.only(right: 20.w),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: AppColors.primaryColor,
              ),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: SvgPicture.asset(
                    'assets/icons/quran.svg',
                    height: 14,
                    width: 14,
                  ),
                ),

                //  decoration: InputDecoration(

                //  ),
              ),

              height: 55.h,
            ),
          ),
        ],
      ),
    );
  }
}
