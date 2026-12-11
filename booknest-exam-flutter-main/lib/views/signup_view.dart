import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controllers.dart';
import '../widgets/common.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(backgroundColor: Colors.transparent),
        body: GetBuilder<SignUpController>(
          init: SignUpController(),
          builder: (c) => ListView(padding: const EdgeInsets.all(24), children: [
            const Text('Create account', style: titleStyle),
            const Text('Join BookNest and save the books you love.', style: greyStyle),
            const SizedBox(height: 24),
            AppField('Enter your full name', Icons.person_outline, c.name),
            AppField('Enter your email', Icons.email_outlined, c.email),
            Obx(() => AppField('At least 6 characters', Icons.lock_outline, c.password,
                obscure: c.hidden.value, onEye: c.hidden.toggle)),
            Obx(() => AppField('Re-enter your password', Icons.lock_outline, c.confirm,
                obscure: c.hiddenConfirm.value, onEye: c.hiddenConfirm.toggle)),
            Obx(() => AppButton('Sign Up', c.signUp, loading: c.loading.value)),
            TextButton(onPressed: Get.back, child: const Text('Already have an account? Login')),
          ]),
        ),
      );
}
