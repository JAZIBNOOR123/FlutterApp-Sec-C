import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_assets.dart';
import '../controllers/auth_controllers.dart';
import '../widgets/common.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: GetBuilder<SplashController>(
          init: SplashController(),
          builder: (c) => Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Image.asset(AppAssets.logo, width: 90),
              const Text('BookNest', style: titleStyle),
              const Text('Discover Your Next Read', style: greyStyle),
              const SizedBox(height: 40),
              Obx(() => c.error.isEmpty
                  ? const CircularProgressIndicator()
                  : Message("Can't reach BookNest", c.error.value, onRetry: c.check)),
            ]),
          ),
        ),
      );
}
