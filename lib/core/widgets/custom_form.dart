import 'package:flutter/material.dart';
import 'package:projects/controller/write_data_cubit/write_data_cubit.dart';
import 'package:projects/core/constants/form_constants.dart';
import 'package:projects/utils/styles/colors_manager.dart';

class CustomForm extends StatelessWidget {
  const CustomForm({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: FormConstants.formKey,
      child: TextFormField(
        autofocus: true,
        maxLines: 2,
        minLines: 1,
        controller: FormConstants.textEditingController,
        onChanged: (value) {

          WriteDataCubit.get(context).updateText(value);
        },
        validator: (value) =>
            _validator(value, WriteDataCubit.get(context).isArabic),
        cursorColor: ColorsManager.black,
        decoration: InputDecoration(
          label: Text(label),
          labelStyle: TextStyle(color: ColorsManager.black),
          errorStyle: TextStyle(color: Colors.red),

          enabledBorder: _outlineInputBorder(),
          focusedBorder: _outlineInputBorder(),
          errorBorder: _outlineInputBorder(hasError: true),
          focusedErrorBorder: _outlineInputBorder(hasError: true),
        ),
      ),
    );
  }
}

String? _validator(String? value, bool isArabic) {
  if (value!.trim().isEmpty) {
    return 'Field Can\'t be Empty';
  }
  for (int i = 0; i < value.length; i++) {
    CharType charType = _getCharType(value.codeUnitAt(i));
    if (charType == CharType.notValid) {
      return 'Char number ${i + 1} is not Valid';
    } else if (charType == CharType.arabic && isArabic == false) {
      return 'Char number ${i + 1} is not English';
    } else if (charType == CharType.english && isArabic) {
      return 'Char number ${i + 1} is not Arabic';
    }
  }
  return null;
}

CharType _getCharType(int asciiCode) {
  if (asciiCode >= 65 && asciiCode <= 90 ||
      asciiCode >= 97 && asciiCode <= 122) {
    return CharType.english;
  } else if (asciiCode >= 1569 && asciiCode <= 1610) {
    return CharType.arabic;
  } else if (asciiCode == 32) {
    return CharType.space;
  }
  return CharType.notValid;
}

OutlineInputBorder _outlineInputBorder({bool hasError = false}) =>
    OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(
        width: 2,
        color: hasError ? Colors.red : ColorsManager.black,
      ),
    );

enum CharType { arabic, english, space, notValid }
