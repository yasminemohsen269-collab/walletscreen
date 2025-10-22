import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:walletscreen/utils/app_assets.dart';
import 'package:walletscreen/utils/app_color.dart';
import 'package:walletscreen/utils/app_styles.dart';
import 'package:walletscreen/widgets/spacing_widgets.dart';

class CardItemWidget extends StatelessWidget {
  const CardItemWidget({
    super.key,
    required this.hight,
    required this.width,
    this.visaText,
  });

  final double hight;
  final double width;
  final String? visaText;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: hight,
          width: width,
          decoration: BoxDecoration(
            color: AppColor.secondaryColor,
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),

        Positioned(
          left: 0,
          bottom: 0,
          child: Image.asset(
            AppAssets.layer2,
            color: Colors.white,
            width: 207.w,
            height: 200.h,
            fit: BoxFit.fill,
          ),
        ),
        Positioned(
          left: 0,
          bottom: 0,
          child: Image.asset(
            AppAssets.layer1,
            color: Colors.white,
            width: 207.w,
            height: 130.h,
            fit: BoxFit.fill,
          ),
        ),

        Positioned(
          bottom: 149.30.h,
          right: 22.w,
          left: 266.w,
          child: Text(
            "Debit",
            style: AppStyles.bkack15boldStyle.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w100,
            ),
          ),
        ),

        HightSpace(height: 40),

        Positioned(
          top: 26.h,
          right: 24.w,
          child: visaText != null
              ? Text(
                  visaText!,
                  style: AppStyles.bkack15boldStyle.copyWith(
                    color: Colors.white,
                  ),
                )
              : const SizedBox.shrink(),
        ),

        Positioned(
          bottom: 60.h,
          right: 60.w,
          child: Text(
            "VALD",
            style: AppStyles.bkack15boldStyle.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w100,
              fontSize: 8,
            ),
          ),
        ),
        Positioned(
          bottom: 52.h,
          right: 60.w,
          child: Text(
            "THRU",
            style: AppStyles.bkack15boldStyle.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w100,
              fontSize: 8,
            ),
          ),
        ),
        Positioned(
          bottom: 50.h,
          right: 10.w,
          child: Text(
            "03/24",
            style: AppStyles.bkack15boldStyle.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w100,
            ),
          ),
        ),

        HightSpace(height: 30),

        Positioned(
          bottom: 43.h,
          left: 24.w,
          child: Text(
            "**** **** **** 0329",
            style: AppStyles.bkack15boldStyle.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w200,
              fontSize: 20,
            ),
          ),
        ),

        Positioned(
          bottom: 19.28.h,
          left: 24.w,
          child: Text(
            "CAMERON WILLIAMSON",
            style: AppStyles.bkack15boldStyle.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w200,
              fontSize: 15,
            ),
          ),
        ),

        Positioned(
          bottom: 17.h,
          right: 28.w,
          child: Container(
            width: 28.w,
            height: 28.h,
            decoration: BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          bottom: 17.h,
          right: 10.w,
          child: Container(
            width: 28.w,
            height: 28.h,
            decoration: BoxDecoration(
              color: Color(0xffF8CB2E).withOpacity(0.8),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}
