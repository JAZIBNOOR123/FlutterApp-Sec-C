import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_assets.dart';
import '../controllers/auth_controllers.dart';
import '../widgets/common.dart';
import 'signup_view.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: GetBuilder<LoginController>(
          init: LoginController(),
          builder: (c) => SafeArea(
            child: ListView(padding: const EdgeInsets.all(24), children: [
              Align(alignment: Alignment.centerLeft, child: Image.asset(AppAssets.logo, width: 60)),
              const SizedBox(height: 16),
              const Text('Welcome back', style: titleStyle),
              const Text('Log in to continue discovering books.', style: greyStyle),
              const SizedBox(height: 24),
              AppField('Enter your email', Icons.email_outlined, c.email),
              Obx(() => AppField('Enter your password', Icons.lock_outline, c.password,
                  obscure: c.hidden.value, onEye: c.hidden.toggle)),
              Obx(() => CheckboxListTile(
                    value: c.remember.value,
                    onChanged: (v) => c.remember.value = v!,
                    title: const Text('Remember Me'),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  )),
              Obx(() => AppButton('Login', c.login, loading: c.loading.value)),
              const SizedBox(height: 24),
              TextButton(
                  onPressed: () => Get.to(() => const SignUpView()),
                  child: const Text("Don't have an account? Sign Up")),
            ]),
          ),
        ),
      );
}
