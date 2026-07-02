import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:t_store/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:t_store/common/widgets/images/t_rounded_image.dart';
import 'package:t_store/common/widgets/shimmers/shimmer.dart';
import 'package:t_store/features/shop/controllers/banner_controller.dart';
import 'package:t_store/features/shop/controllers/home_controller.dart';
import 'package:t_store/utils/constants/colors.dart';
import 'package:t_store/utils/constants/sizes.dart';

class TPromoSlider extends StatelessWidget {
  const TPromoSlider({
    super.key, required List<String> banners,
  });

  
  @override
  Widget build(BuildContext context) {
final controller = Get.put(BannerController());
    return Obx(
      () {
       
       if(controller.isLoading.value){
        return const TShimmerEffect(
          width: double.infinity,
          height: 200,
        );
       }

       if(controller.banners.isEmpty){
        return const SizedBox(
          height: 200,
          child: Center(
            child: Text('No banners available'),
          ),
        );
       } else{
          return Column(
        children: [
          CarouselSlider(
          options: CarouselOptions(
            viewportFraction: 1,
            onPageChanged: (index, _) => controller.updatePageIndicator(index),
            
          ),
            items: controller.banners.map((banner) => TRoundedImage(
            imageUrl: banner.imageUrl, isNetworkImage: true, onPressed: () => Get.toNamed(banner.targetScreen),
          )).toList(),
          ),
          const SizedBox(height: TSizes.spaceBtwItems,),
           Center(
             child: Obx(
               () => Row( 
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (int i = 0; i < 3; i++)
                   
                   TCircularContainer(
                    width: 20,
                    height: 4,
                  
                    backgroundColor: controller.carousalCurrentIndex.value == i ? TColors.primary : TColors.grey,
                  )
                ],
                       ),
             ),
           )
        ],
      );
       }

    
      }
    );
  }
}
