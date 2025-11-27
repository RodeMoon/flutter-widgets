import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

class SlideInfo {
  final String title;
  final String caption;
  final String imageUrl;

  SlideInfo(this.title, this.caption, this.imageUrl);
}

final slides = <SlideInfo>[
  SlideInfo(
    'Busca la comida',
    'Encuentra los mejores restaurantes cerca de ti',
    '500',
  ),
  SlideInfo('Entrega rápida', 'Recibe tu pedido en menos de 30 minutos', '501'),
  SlideInfo(
    'Disfruta la comida',
    'Deliciosos platillos a solo un clic de distancia',
    '502',
  ),
  SlideInfo(
    'Califica tu experiencia',
    'Ayuda a otros usuarios a elegir los mejores restaurantes',
    '503',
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

  @override
  void initState() {
    super.initState();

    pageViewController.addListener(() {
      final page = pageViewController.page ?? 0;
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
      body: Stack(
        children: [
          PageView(
            controller: pageViewController,
            physics: const BouncingScrollPhysics(),
            children: slides
                .map(
                  (slideData) => _Slide(
                    title: slideData.title,
                    caption: slideData.caption,
                    imageUrl: slideData.imageUrl,
                  ),
                )
                .toList(),
          ),
          // Animated TextButton (Salir) shown only on last page
          if (isLastPage)
            Positioned(
              bottom: 30,
              right: 30,
              child: FadeInLeft(
                from: 20,
                delay: const Duration(milliseconds: 200),
                child: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Salir'),
                ),
              ),
            ),
          // Siguiente button with action and entrance animation
          Positioned(
            bottom: 30,
            left: 30,
            child: FadeInRight(
              from: 20,
              delay: const Duration(seconds: 1),
              child: FilledButton(
                onPressed: onNextPressed,
                child: Text(isLastPage ? 'Comenzar' : 'Siguiente'),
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
  final String imageUrl;
  const _Slide({
    required this.title,
    required this.caption,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.network('https://picsum.photos/id/$imageUrl/600/500'),
          const SizedBox(height: 20),
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          Text(
            caption,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
