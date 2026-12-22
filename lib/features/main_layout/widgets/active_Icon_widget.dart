import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ActiveIconWidget extends StatelessWidget {
  const ActiveIconWidget({super.key, required this.icon});
 final String icon;
  @override
  Widget build(BuildContext context) {
    return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(66),
                ),
                child: SvgPicture.asset(
                  icon,
                  width: 24,
                  height: 24,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
              );
  }
}