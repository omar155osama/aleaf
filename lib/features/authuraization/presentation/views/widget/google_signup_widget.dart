import 'package:aleaf/core/utlis/constant.dart';
import 'package:flutter/material.dart';

class GoogleSignupWidget extends StatelessWidget {
  const GoogleSignupWidget({
    super.key,
    required this.googleFun,
    required this.facebookFun,
  });
  final void Function() googleFun;
  final void Function() facebookFun;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        SizedBox(
          height: 50,
          width: MediaQuery.of(context).size.width * .9,
          child: OutlinedButton(
            onPressed: googleFun,
            style: OutlinedButton.styleFrom(
              backgroundColor: kPrimaryColor,
              side: const BorderSide(color: Colors.grey, width: 1.0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/g.png', height: 40),
                const SizedBox(width: 18),
                const Text(
                  'Continue with Google   ',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 8),
        SizedBox(
          height: 50,
          width: MediaQuery.of(context).size.width * .9,
          child: OutlinedButton(
            onPressed: facebookFun,
            style: OutlinedButton.styleFrom(
              backgroundColor: kPrimaryColor,
              side: const BorderSide(color: Colors.grey, width: 1.0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/f.png', height: 40),
                const SizedBox(width: 12),
                const Text(
                  'Continue with Facebook',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
