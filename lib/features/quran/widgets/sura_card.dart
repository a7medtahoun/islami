import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islam_app/core/app_colors.dart';
import 'package:islam_app/core/app_constants.dart';
import 'package:islam_app/core/app_text_style.dart';

class SuraCard extends StatelessWidget {
  const SuraCard({
    super.key,
    required this.nameEn,
    required this.nameAr,
    required this.verses,
  });
  final String nameEn;
  final String nameAr;
  final String verses;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18),
      width: 283.w,
      height: 150.h,
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: .center,
              crossAxisAlignment: .start,
              children: [
                Text(nameEn, style: AppTextStyle.mostRecentlySuras),
                SizedBox(height: 8.h),
                Text(nameAr, style: AppTextStyle.mostRecentlySuras),
                SizedBox(height: 8.h),
                Text(verses, style: AppTextStyle.versesNumber),
              ],
            ),
          ),
          Expanded(child: Image.asset(AppConstants.quranSura)),
        ],
      ),
    );
  }
}
