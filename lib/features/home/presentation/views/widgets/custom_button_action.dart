
import 'package:bookly_app/core/utils/styles.dart';
import 'package:flutter/material.dart';

class CustomButtonAction extends StatelessWidget {
  const CustomButtonAction({
    super.key,
    required this.text,
    required this.textColor,
    required this.backGroundColor,
    this.borderRadius,
    required this.onPressed,  this.fontSize,
  });
  final String text;
  final Color textColor;
  final Color backGroundColor;
  final double? fontSize;
  final BorderRadiusGeometry? borderRadius;
  final void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: TextButton(
        
        style: TextButton.styleFrom(
        
          backgroundColor: backGroundColor,
          shape: RoundedRectangleBorder(
            borderRadius:borderRadius?? BorderRadiusGeometry.only(topLeft:Radius.circular(16),
            bottomLeft: Radius.circular(16)),
          ),
      
        ),
        onPressed: onPressed,
        child: Text(text, style: Styles.textStyle18.copyWith(color: textColor,fontWeight: FontWeight.w800,fontSize: fontSize)),
      ),
    );
  }
}
