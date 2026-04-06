import 'package:aleaf/core/utlis/constant.dart';
import 'package:flutter/material.dart';

class TextSwitchWidget extends StatelessWidget {
  const TextSwitchWidget({
    super.key,
    required this.text1,
    required this.text2,
    required this.ontap,
  });
  final String text1;
  final String text2;
  final void Function() ontap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text1,
          style: TextStyle(
            wordSpacing: 2,
            fontSize: 14,
            color: kSeconderyColor,
          ),
        ),
        SizedBox(width: 8),
        TextButton(
          onPressed: ontap,
          child: Text(
            text2,
            style: TextStyle(
              wordSpacing: 0.7,
              fontSize: 15.5,
              decoration: TextDecoration.underline,
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }
}
