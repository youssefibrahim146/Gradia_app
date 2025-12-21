import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/features/home/presentation/view_model/banner_state.dart';

class BannerHome extends StatelessWidget {
  BannerHome({super.key});

  final List<String> bannerImages = [
    AssetManager.banner,
    AssetManager.banner,
    AssetManager.banner,
    AssetManager.banner,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 170,
          width: double.infinity,
          child: CarouselSlider(
            items: bannerImages
                .map(
                  (img) => Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      image: DecorationImage(
                        image: AssetImage(img),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                )
                .toList(),
            options: CarouselOptions(
              height: 170,
              autoPlay: true,
              viewportFraction: 1,
              enlargeCenterPage: false,
              autoPlayInterval: const Duration(seconds: 3),
              autoPlayAnimationDuration: const Duration(milliseconds: 700),
              onPageChanged: (index, reason) {
                context.read<BannerCubit>().changeIndex(index);
              },
            ),
          ),
        ),

        8.margin,

        BlocBuilder<BannerCubit, int>(
          builder: (context, currentIndex) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                bannerImages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  width: currentIndex == index ? 16 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: currentIndex == index
                        ? ColorsManager.primary
                        : ColorsManager.secondary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            );
          },
        ),
        Container(
          margin: const EdgeInsets.only(top: 12),
          width: 235,
          height: 3,
          decoration: BoxDecoration(
            color: ColorsManager.primaryTransparent,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}
