import 'package:digital_readiness/core/style/repo.dart';
import 'package:digital_readiness/features/auth/register/controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RegisterPageController());
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              StyleRepo.bluemedium,
              StyleRepo.blueGray.withValues(alpha: 0.8),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Form(
          key: controller.formKey,
          child: ListView(
            padding: EdgeInsets.all(15),
            children: [
              SizedBox(height: MediaQuery.sizeOf(context).height * .08),
              Center(
                child: Container(
                  height: 90,
                  width: 90,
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
                    size: 60,
                    color: StyleRepo.bluemedium,
                  ),
                ),
              ),
              SizedBox(height: 30),
              Center(
                child: Text(
                  "Create New Account",
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall!
                      .copyWith(color: StyleRepo.white, fontSize: 28),
                ),
              ),
              SizedBox(height: 25),
              TextFormField(
                controller: controller.firstName,
                decoration: InputDecoration(
                  hintText: "First Name",
                  prefixIcon:
                      Icon(Icons.person_outline, color: StyleRepo.bluemedium),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Name is required" : null,
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: controller.lastName,
                decoration: InputDecoration(
                  hintText: "Last Name",
                  prefixIcon:
                      Icon(Icons.person_outline, color: StyleRepo.bluemedium),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Name is required" : null,
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: controller.username,
                decoration: InputDecoration(
                  hintText: "username",
                  prefixIcon: Icon(Icons.person, color: StyleRepo.bluemedium),
                ),
                validator: (value) {
                  if (value!.isEmpty) return "Username is required";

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
                  if (value!.isEmpty) return "Password is required";
                  if (value.length < 8)
                    return "Password must be at least 8 characters";
                  return null;
                },
              ),
              SizedBox(height: 20),
              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Confirm Password",
                  prefixIcon:
                      Icon(Icons.lock_outline, color: StyleRepo.bluemedium),
                ),
                validator: (value) {
                  if (value!.isEmpty) return "Please confirm your password";
                  if (value != controller.password.text)
                    return "Passwords do not match";
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: controller.confirm,
                child: Text(
                  "Sign Up",
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account?",
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Colors.white,
                        ),
                  ),
                  TextButton(
                    onPressed: () => Get.back(),
                    child: Text(
                      "Login",
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: StyleRepo.ivory,
                          ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
