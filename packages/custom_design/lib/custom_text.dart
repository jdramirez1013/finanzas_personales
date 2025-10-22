import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  String text;
  FontWeight? fontWeight;
  double? fontSize;
  Color? color;

  CustomText({
    required this.text,
    this.fontWeight,
    this.fontSize,
    this.color,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color ?? Colors.black,
      ),
    );
  }

  static CustomText title(String text, {Color? color}) {
    return CustomText(
      text: text,
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: color,
    );
  }

  static CustomText subtitle(String text, {Color? color}) {
    return CustomText(
      text: text,
      fontSize: 17,
      fontWeight: FontWeight.w800,
      color: color,
    );
  }

  static CustomText label(String text) {
    return CustomText(text: text, fontSize: 15, fontWeight: FontWeight.w200);
  }
}
