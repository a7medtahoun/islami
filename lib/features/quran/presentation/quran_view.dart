import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islam_app/core/app_colors.dart';
import 'package:islam_app/core/app_constants.dart';
import 'package:islam_app/core/app_text_style.dart';
import 'package:islam_app/core/text_in_app.dart';
import 'package:islam_app/features/quran/data/suras_data.dart';
import 'package:islam_app/features/quran/widgets/sura_card.dart';
import 'package:islam_app/features/quran/widgets/suras_list.dart';
class QuranView extends StatelessWidget {
  const QuranView({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 20.w),
      child: Column(
        children: [
          SizedBox(height: 192.h),
          Padding(
            padding: EdgeInsets.only(right: 20.w),
            child: TextField(
              style: AppTextStyle.hintTextForSearchBar,
              cursorColor: AppColors.primaryColor,
              decoration: InputDecoration(
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(12),
                  child: SvgPicture.asset(
                    AppConstants.svgrepo,
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(
                      Color(0xFFE2BE7F),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: BorderSide(
                    width: 2,
                    color: AppColors.primaryColor,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: BorderSide(
                    width: 2,
                    color: AppColors.primaryColor,
                  ),
                ),
                hint: Text(
                  TextInApp.suraName,
                  style: AppTextStyle.hintTextForSearchBar,
                ),
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Align(
            alignment: AlignmentGeometry.centerLeft,
            child: Text(
              TextInApp.mostRecently,
              style: AppTextStyle.mostRecentlyStyle,
            ),
          ),
          SizedBox(height: 10.h),
          SizedBox(
            height: 150.h,
            child: ListView.separated(
              separatorBuilder: (context, index) {
                return SizedBox(width: 10.w);
              },
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                var data = SurasData.suras[index];
                return SuraCard(
                  nameEn: data.nameEn,
                  nameAr: data.nameAr,
                  verses: data.versesCount,
                );
              },
              itemCount: SurasData.suras.length,
            ),
          ),
          SizedBox(height: 10.h),
          Align(
            alignment: AlignmentGeometry.centerLeft,
            child: Text(TextInApp.surasList, style: AppTextStyle.surasList),
          ),
          SizedBox(height: 10.h),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.only(right: 23.w),
              itemBuilder: (context, index) {
                var data = SurasData.suras[index];
                return SurasList(
                  number: data.number,
                  nameAr: data.nameAr,
                  nameEn: data.nameEn,
                  verses: data.versesCount,
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return Divider(indent: 30, endIndent: 30);
              },
              itemCount: SurasData.suras.length,
            ),
          ),
        ],
      ),
    );
  }
}
