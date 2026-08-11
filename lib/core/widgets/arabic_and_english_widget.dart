import 'package:flutter/material.dart';
import 'package:projects/controller/write_data_cubit/write_data_cubit.dart';
import 'package:projects/utils/styles/colors_manager.dart';

class ArabicAndEnglishWidget extends StatelessWidget {
  const ArabicAndEnglishWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        LanguageItem(isArabic: true),
        SizedBox(width: 5),
        LanguageItem(isArabic: false),
      ],
    );
  }
}

class LanguageItem extends StatelessWidget {
  const LanguageItem({super.key, required this.isArabic});

  final bool isArabic;

  @override
  Widget build(BuildContext context) {
    return InkWell(customBorder: CircleBorder(),
      onTap: () {
        WriteDataCubit.get(context).updateIsArabic(isArabic);
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 500),
        alignment: Alignment.center,
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          color: isArabic == WriteDataCubit.get(context).isArabic
              ? ColorsManager.black
              : ColorsManager.white,
          shape: BoxShape.circle,
          border: Border.all(color: ColorsManager.black, width: 2),
        ),
        child: Text(
          isArabic ? 'ar' : 'en',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isArabic == WriteDataCubit.get(context).isArabic
                ? ColorsManager.white
                : ColorsManager.black,
          ),
        ),
      ),
    );
  }
}
