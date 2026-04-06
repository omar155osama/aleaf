import 'package:aleaf/core/utlis/constant.dart';
import 'package:aleaf/features/authuraization/presentation/views/signup_view.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key});
  @override
  Widget build(BuildContext context) {
    final List<PageViewModel> pages = [
      PageViewModel(
        titleWidget: Text(
          "All Your Pet Needs in One Place",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),

        body:
            "From products and services to adoption, everything you need for your beloved pet is here.",
        image: Padding(
          padding: const EdgeInsets.only(bottom: 36.0),
          child: Image.asset(
            'assets/onboarding_image1.png',
            fit: BoxFit.contain,
          ),
        ),
        decoration: PageDecoration(
          imageFlex: 3,
          contentMargin: EdgeInsets.symmetric(horizontal: 16),
        ),
      ),

      PageViewModel(
        titleWidget: Text(
          "Find Your New Best Friend",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        body:
            "Discover loving pets waiting for a forever home. choose your new friend with just a few taps.",
        image: Padding(
          padding: EdgeInsets.only(top: 40),
          child: Image.asset(
            'assets/onboarding_image2.png',
            fit: BoxFit.contain,
          ),
        ),
        decoration: PageDecoration(
          imageFlex: 3,
          contentMargin: EdgeInsets.symmetric(horizontal: 16),
        ),
      ),
    ];
    return Column(
      children: [
        Expanded(
          child: IntroductionScreen(
            globalBackgroundColor: kPrimaryColor,
            pages: pages,
            showNextButton: true,
            next: Text("Next", style: TextStyle(color: kPrimaryColor)),
            done: const Text("Done", style: TextStyle(color: kPrimaryColor)),
            onDone: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return SignupView();
                  },
                ),
              );
            },
            doneStyle: TextButton.styleFrom(
              backgroundColor: kSeconderyColor,
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            nextStyle: TextButton.styleFrom(
              backgroundColor: kSeconderyColor,
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            dotsDecorator: DotsDecorator(
              size: Size.square(10),
              activeSize: Size(20, 10),
              color: Colors.black26,
              activeColor: kSeconderyColor,
              spacing: EdgeInsets.symmetric(horizontal: 3.0),
              activeShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25.0),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
