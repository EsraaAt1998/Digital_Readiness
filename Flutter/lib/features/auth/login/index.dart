
import 'package:digital_readiness/core/routes/routes.dart';
import 'package:digital_readiness/core/style/repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginPageController());

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              StyleRepo.bluemedium,
              StyleRepo.blueGray.withValues(alpha: 0.8),
            ],
          ),
        ),
        child: Form(
          key: controller.formKey,
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 30),
            children: [
              SizedBox(height: MediaQuery.sizeOf(context).height * .20),
              Center(
                child: Container(
                  height: 110,
                  width: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: StyleRepo.white,
                    boxShadow: [
                      BoxShadow(
                        color: StyleRepo.black.withOpacity(0.15),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.insights_rounded,
                    size: 80,
                    color: StyleRepo.bluemedium,
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.sizeOf(context).height * .10),
              Center(
                child: Text(
                  "Login",
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall!
                      .copyWith(color: StyleRepo.white, fontSize: 26),
                ),
              ),
              SizedBox(height: 30),
              TextFormField(
                controller: controller.username,
                decoration: InputDecoration(
                  hintText: "username",
                  prefixIcon: Icon(Icons.person, color: StyleRepo.bluemedium),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "username is required";
                  }

                  return null;
                },
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: controller.password,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Password",
                  prefixIcon:
                      Icon(Icons.lock_outline, color: StyleRepo.bluemedium),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Password is required";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: controller.confirm,
                child: Text(
                  "Login",
                ),
              ),
              SizedBox(height: 25),
              TextButton(
                onPressed: () => Get.toNamed(Pages.register.value),
                child: Text(
                  "Create a new account",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: StyleRepo.ivory,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
