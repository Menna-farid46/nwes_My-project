import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_project/core/resource/AssetsManager.dart';
import 'package:news_project/core/resource/ColorsManager.dart';
import 'package:news_project/core/resource/StringsManager.dart';

class CustomDrawer extends StatelessWidget {
void Function() gotohome;
CustomDrawer(this.gotohome);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: ColorsManager.lightprimarycolor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
      child: Column(
        children: [
          Container(
            height: 166.h,
            width: double.infinity,
            alignment: Alignment.center,
            color: ColorsManager.lightsecoundarycolor,
            child: Text(
              StringsManager.newsapp,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Expanded(
            child: Padding(
              padding: REdgeInsets.all(16), //REdgeInsets=>responsive
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      gotohome();
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          AssetsManager.home,
                          height: 24.h,
                          width: 24.w,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          StringsManager.gotohome,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                color: ColorsManager.lightsecoundarycolor,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
