import 'package:carousel_slider/carousel_slider.dart';
import 'package:chp_foundation/provider/home_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ImageCarousal extends StatefulWidget {
  const ImageCarousal({Key? key}) : super(key: key);

  @override
  State<ImageCarousal> createState() => _ImageCarousalState();
}

class _ImageCarousalState extends State<ImageCarousal> {
  int _current = 0;
  @override
  Widget build(BuildContext context) {
    return Selector<HomeScreenProvider, List<String>?>(
      shouldRebuild: (prev, next) => prev != next,
      selector: (context, homeScreenProvider) => homeScreenProvider.banners,
      builder: (context, banners, _) {
        if (banners != null) {
          return Column(
            children: [
              CarouselSlider(
                options: CarouselOptions(
                  height: MediaQuery.of(context).size.height * 0.3,
                  disableCenter: false,
                  autoPlay: true,
                  viewportFraction: 0.8,
                  enlargeCenterPage: true,
                  enlargeStrategy: CenterPageEnlargeStrategy.height,
                  // aspectRatio: 1.0,
                  onPageChanged: (index, _) {
                    setState(() {
                      _current = index;
                    });
                  },
                ),
                items: banners.map((e) {
                  return ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(12.0)),
                    child: Image.network(e
                        // height: 150,
                        ),
                  );
                }).toList(),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: banners.map(
                  (image) {
                    //these two lines
                    int index = banners.indexOf(image); //are changed
                    return Container(
                      width: _current == index ? 10.0 : 8.0,
                      height: _current == index ? 10.0 : 8.0,
                      margin: const EdgeInsets.symmetric(
                          vertical: 10.0, horizontal: 2.0),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _current == index ? Colors.blue : Colors.grey,
                      ),
                    );
                  },
                ).toList(),
              ),
            ],
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
