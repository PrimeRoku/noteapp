import 'package:flutter/material.dart';
import 'package:projects/controller/write_data_cubit/write_data_cubit.dart';
import 'package:projects/utils/styles/colors_manager.dart';

class ColorsWidget extends StatelessWidget {
  const ColorsWidget({super.key, required this.activeColor});

  final int activeColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: Center(
        child: ListView.separated(shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) => InkWell(
            onTap: () => WriteDataCubit.get(
              context,
            ).updateColor(ColorsManager.colors[index]),
            child: Container(
              height: 35,
              width: 35,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(ColorsManager.colors[index]),
                border: isActiveColor(activeColor, ColorsManager.colors[index])
                    ? Border.all(width: 2)
                    : null,
              ),
              child: isActiveColor(activeColor, ColorsManager.colors[index])
                  ? Icon(Icons.done)
                  : null,
            ),
          ),
          separatorBuilder: (context, index) => SizedBox(width: 7),
          itemCount: ColorsManager.colors.length,
        ),
      ),
    );
  }
}

bool isActiveColor(int activeColor, int selectedColor) {
  return activeColor == selectedColor;
}
