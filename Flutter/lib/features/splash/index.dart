import 'package:digital_readiness/core/style/repo.dart';
import 'package:digital_readiness/features/splash/controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashScreenController());

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              StyleRepo.blue,
              StyleRepo.blueGray.withOpacity(0.8),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 110,
                width: 110,
                decoration: BoxDecoration(
                  color: StyleRepo.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.insights_rounded,
                  size: 90,
                  color: StyleRepo.blue,
                ),
              ),
              const SizedBox(height: 40),
              Text(
                'Digital Readiness Syria',
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                      color: StyleRepo.ivory,
                      fontWeight: FontWeight.bold,
                      fontSize: 26,
                    ),
              ),
              const SizedBox(height: 30),
              CircularProgressIndicator(
                color: StyleRepo.ivory,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
