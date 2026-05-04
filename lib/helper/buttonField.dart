import 'package:flutter/material.dart';

class Buttonfield extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed; 
  final Color backgroundColor;
  final Color textColor;
  final double radius;
  final double height;
  final double width;
  final String fontStyle;
  final FontWeight fontWeight;
  final bool isLoading;
  final double fontSize;

  const Buttonfield({
    super.key,
    required this.text,
    required this.onPressed,
    required this.backgroundColor,
    this.textColor = Colors.white,
    this.radius = 12,
    this.height = 50,
    this.width = double.infinity,
    required this.fontStyle,
    required this.fontWeight,
    this.fontSize = 0,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
             disabledBackgroundColor: backgroundColor.withOpacity(0.6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius), 
          ),
        ),
        child: isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
                text,
                style: TextStyle(
                  color: textColor,
                  fontWeight: fontWeight,
                  fontFamily: fontStyle,
                  fontSize: fontSize == 0 ? null : fontSize,
                ),
              ),
      ),
    );
  }
}