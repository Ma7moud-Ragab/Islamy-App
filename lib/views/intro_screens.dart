import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami/views/home_page.dart';
import 'package:islami/widgets/colors.dart';

class IntroScreens extends StatelessWidget {
  const IntroScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      globalBackgroundColor: Color(0xFF202020),
      pages: [
        PageViewModel(
          titleWidget: SizedBox.shrink(),
          bodyWidget: Column(
            children: [
              Image.asset('assets/images/islami.png'),
              Image.asset('assets/images/viewn.png', height: 350),
              SizedBox.fromSize(size: const Size(0, 50)),
              Image.asset('assets/images/intro1/welcome.png'),
            ],
          ),
        ),
        PageViewModel(
          titleWidget: SizedBox.shrink(),
          bodyWidget: Column(
            children: [
              Image.asset('assets/images/islami.png'),
              Image.asset('assets/images/intro1/view.png', height: 320),
              Image.asset('assets/images/intro1/welcome.png'),
              SizedBox.fromSize(size: const Size(0, 30)),
              Image.asset('assets/images/intro1/text2.png'),
            ],
          ),
        ),
        PageViewModel(
          titleWidget: SizedBox.shrink(),
          bodyWidget: Column(
            children: [
              Image.asset('assets/images/islami.png'),
              Image.asset('assets/images/kabba.png', height: 350),
              Image.asset('assets/images/ReadingtheQuran.png'),
              SizedBox.fromSize(size: const Size(0, 30)),
              Image.asset('assets/images/read.png'),
            ],
          ),
        ),
        PageViewModel(
          titleWidget: SizedBox.shrink(),
          bodyWidget: Column(
            children: [
              Image.asset('assets/images/islami.png'),
              Image.asset('assets/images/frame1.png', height: 320),
              SizedBox.fromSize(size: const Size(0, 20)),
              Image.asset('assets/images/Bearish.png'),
              SizedBox.fromSize(size: const Size(0, 20)),
              Image.asset('assets/images/text4.png'),
            ],
          ),
        ),
        PageViewModel(
          titleWidget: SizedBox.shrink(),
          bodyWidget: Column(
            children: [
              Image.asset('assets/images/islami.png'),
              Image.asset('assets/images/frame2.png', height: 320),
              SizedBox.fromSize(size: const Size(0, 20)),
              Image.asset('assets/images/text5.png'),
              SizedBox.fromSize(size: const Size(0, 20)),
              Image.asset('assets/images/text6.png'),
            ],
          ),
        ),
      ],
      next: const Text(
        'Next',
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.primaryColor,
        ),
      ),
      back: const Text(
        'Back',
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.primaryColor,
        ),
      ),
      showBackButton: true,
      done: const Text(
        'Done',
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.primaryColor,
        ),
      ),

      dotsDecorator: DotsDecorator(
        activeColor: AppColors.primaryColor,
        color: Colors.grey,
        size: const Size(10.0, 10.0),
        activeSize: const Size(18.0, 10.0),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.0),
        ),
      ),
      onDone: () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      ),
    );
  }
}
