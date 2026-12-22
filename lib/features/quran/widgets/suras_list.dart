import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islam_app/core/app_constants.dart';
import 'package:islam_app/core/app_text_style.dart';

class SurasList extends StatelessWidget {
  const SurasList({
    super.key,
    required this.number,
    required this.nameAr,
    required this.nameEn,
    required this.verses,
  });
  final int number;
  final String nameAr;
  final String nameEn;
  final String verses;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 386.w,
      height: 63.h,
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 52.w,
                height: 52.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppConstants.numberFrame),
                  ),
                ),
                child: Center(
                  child: Text(
                    "$number",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: "first",
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 15.w),
              SizedBox(
                height: 63.h,
                child: Column(
                  mainAxisAlignment: .center,
                  crossAxisAlignment: .start,
                  children: [
                    Text(nameEn, style: AppTextStyle.surasName),
                    Text(verses, style: AppTextStyle.versesNumberinSurasList),
                  ],
                ),
              ),
            ],
          ),
          Text(nameAr, style: AppTextStyle.surasName),
        ],
      ),
    );
  }
}
