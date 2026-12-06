import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vetcare/core/helpers/spacing.dart';
import 'package:vetcare/core/utils/themes/app_colors.dart';
import 'package:vetcare/core/utils/themes/text_styles.dart';

class BookingSelectionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData? icon;
  final String? imagePath;
  final bool isSelected;
  final VoidCallback? onTap;

  const BookingSelectionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    this.icon,
    this.imagePath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected && imagePath == null
          ? AppColors.softMint
          : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
        side: BorderSide(
          color: isSelected ? AppColors.deepGreen : AppColors.bookingBorder,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(10.r),
          child: Row(
            children: [
              if (imagePath != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: CachedNetworkImage(
                   imageUrl:  imagePath!,
                    width: 54.w,
                    height: 54.w,
                    fit: BoxFit.cover,
                    errorWidget: (_, _, _) {
                      return Container(
                        width: 54.w,
                        height: 54.w,
                        decoration: const BoxDecoration(
                          shape: BoxShape.rectangle,
                          color: AppColors.lightGreen,
                        ),
                        child: const Icon(
                          Icons.local_hospital_outlined,
                          color: AppColors.deepGreen,
                        ),
                      );
                    },
                  ),
                )
              else
                Container(
                  width: 38.w,
                  height: 38.w,
                  decoration: BoxDecoration(
                    color: AppColors.bookingLight,
                    borderRadius: BorderRadius.circular(11.r),
                  ),
                  child: Icon(icon, color: AppColors.deepGreen, size: 22.sp),
                ),
              horizontalSpace(10.w),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.font13DarkGreenSemiBold),
                   horizontalSpace(5.w),
                    Text(
                      subtitle,
                      style: AppTextStyles.font11LightGreySemiBold,
                    ),
                  ],
                ),
              ),

              Container(
                width: 19.w,
                height: 19.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFBDD3D0)),
                ),
                child: isSelected
                    ? Center(
                        child: Container(
                          width: 11.w,
                          height: 11.w,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.deepGreen,
                          ),
                        ),
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
