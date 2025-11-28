import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

class SlideInfo {
  final String title;
  final String caption;
  final String imageAsset;

  SlideInfo(this.title, this.caption, this.imageAsset);
}

final slides = <SlideInfo>[
  SlideInfo(
    'We Boom',
    'It is a six-track EP that features the title track, "Boom".',
    '1.png',
  ),
  SlideInfo(
    'BEATBOX',
    'It features four new tracks, including the title song "Beatbox".',
    '2.png',
  ),
  SlideInfo(
    'CANDY',
    'Featuring a cheerful, festive theme with the remake of the 1996 hit song "Candy" by H.O.T.',
    '3.png',
  ),
  SlideInfo(
    'Dream SCAPE',
    'The album features six tracks, including the title track "Dream SCAPE".',
    '4.png',
  ),
  SlideInfo(
    'GO BACK TO THE FUTURE',
    'Explores a time travel concept to reflect on their journey and future.',
    '5.png',
  ),
];

class AppTutorialScreen extends StatefulWidget {
  const AppTutorialScreen({super.key});

  @override
  State<AppTutorialScreen> createState() => _AppTutorialScreenState();
}

class _AppTutorialScreenState extends State<AppTutorialScreen> {
  final PageController pageViewController = PageController();
  bool isLastPage = false;
  double currentPage = 0.0;

  @override
  void initState() {
    super.initState();

    pageViewController.addListener(() {
      final page = pageViewController.page ?? 0;
      // update parallax value
      if (currentPage != page) {
        currentPage = page;
        setState(() {});
      }

      if (!isLastPage && page >= (slides.length - 1.5)) {
        isLastPage = true;
        setState(() {});
      } else if (isLastPage && page < (slides.length - 1.5)) {
        isLastPage = false;
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    pageViewController.dispose();
    super.dispose();
  }

  void onNextPressed() {
    if (isLastPage) {
      Navigator.of(context).pop();
      return;
    }

    pageViewController.nextPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // use Stack to place background gif under PageView
      body: Stack(
        children: [
          // Background GIF (add assets/gifs/bg.gif to pubspec)
          Positioned.fill(
            child: Image.asset('assets/gifs/bg.gif', fit: BoxFit.cover),
          ),

          // Gradient overlay to improve contrast
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.45),
                    Colors.transparent,
                    Colors.black.withOpacity(0.25),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // PageView with parallax slides
          PageView.builder(
            controller: pageViewController,
            physics: const BouncingScrollPhysics(),
            itemCount: slides.length,
            itemBuilder: (context, index) {
              final slide = slides[index];
              final offset = (index - currentPage); // parallax factor
              return _Slide(
                title: slide.title,
                caption: slide.caption,
                imageAsset: slide.imageAsset,
                parallaxOffset: offset,
              );
            },
          ),

          if (isLastPage)
            Positioned(
              bottom: 30,
              right: 30,
              child: FadeInLeft(
                from: 20,
                delay: const Duration(milliseconds: 200),
                child: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Exit'),
                ),
              ),
            ),

          Positioned(
            bottom: 30,
            left: 30,
            child: FadeInRight(
              from: 20,
              delay: const Duration(seconds: 1),
              child: FilledButton(
                onPressed: onNextPressed,
                child: Text(isLastPage ? 'Start' : 'Next album'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final String title;
  final String caption;
  final String imageAsset;
  final double parallaxOffset; // negative -> move left, positive -> move right

  const _Slide({
    required this.title,
    required this.caption,
    required this.imageAsset,
    required this.parallaxOffset,
  });

  @override
  Widget build(BuildContext context) {
    // Parallax translation amount
    final double translateX = parallaxOffset * 40;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Parallax image
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Transform.translate(
              offset: Offset(translateX, 0),
              child: Image.asset(
                'assets/images/$imageAsset',
                fit: BoxFit.cover,
                height: 320,
                width: double.infinity,
              ),
            ),
          ),
          const SizedBox(height: 20),
          FadeInUp(
            child: Text(title, style: Theme.of(context).textTheme.titleLarge),
          ),
          const SizedBox(height: 10),
          FadeInUp(
            delay: const Duration(milliseconds: 200),
            child: Text(
              caption,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
