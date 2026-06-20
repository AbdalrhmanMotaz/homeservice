import 'package:flutter/material.dart';
import 'package:homeservice/core/styles/app_colors.dart';
import 'package:homeservice/core/styles/app_sizes.dart';
import 'package:homeservice/core/styles/app_style.dart';
import 'package:homeservice/features/auth/data/auth_service/auth_service.dart';
import 'package:homeservice/features/auth/presentation/view/register.dart';
import 'package:homeservice/features/auth/presentation/widgets/castom_text_fild.dart';

class LoginScrean extends StatelessWidget {
  LoginScrean({super.key});
  TextEditingController emailcontrolaer = TextEditingController();
  TextEditingController passwordcontrolaer = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(
            top: AppSizes.p12,
            right: AppSizes.p12,
            left: AppSizes.p12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Welcome Back!", style: AppStyles.title),
              Text(
                "Enter your email to start shopping and getawesome deals today",
                style: AppStyles.subtitle,
              ),
              SizedBox(height: AppSizes.h50),
              CastomTextForm(
                controller: emailcontrolaer,
                hinttext: "email",
                labeltaxt: "email",
                icon: Icons.email,
              ),
              SizedBox(height: AppSizes.h30),
              CastomTextForm(
                controller: passwordcontrolaer,
                hinttext: "password",
                labeltaxt: "password",
                icon: Icons.lock,
                ispassword: true,
              ),
              SizedBox(height: AppSizes.h20),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RegisterPage()),
                  );
                },
                child: Text(
                  "forgot your password ?",
                  style: AppStyles.greentexte,
                ),
              ),
              SizedBox(height: AppSizes.h20),
              MaterialButton(
                onPressed: () async {
                  await AuthService.login(
                    email: emailcontrolaer.text,
                    password: passwordcontrolaer.text,
                  );
                },
                child: Text("Loge In"),
                color: AppColors.green,
                height: AppSizes.h40,
                minWidth: double.infinity,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(8),
                ),
              ),
              SizedBox(height: AppSizes.h20),
              Row(
                children: [
                  Text("Don't have an account? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => RegisterPage()),
                      );
                    },
                    child: Text("Register", style: AppStyles.greentexte),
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

