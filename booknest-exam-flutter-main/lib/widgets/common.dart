import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';

void toast(String message) {
  Get.closeAllSnackbars();
  Get.rawSnackbar(
      message: message,
      backgroundColor: AppColors.dark,
      margin: const EdgeInsets.all(16),
      borderRadius: 10);
}

const titleStyle = TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.dark);
const greyStyle = TextStyle(color: AppColors.grey);

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool loading, outlined;
  const AppButton(this.text, this.onTap, {super.key, this.loading = false, this.outlined = false});

  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        height: 50,
        child: OutlinedButton(
          onPressed: loading ? null : onTap,
          style: OutlinedButton.styleFrom(
            backgroundColor: outlined ? Colors.transparent : AppColors.primary,
            foregroundColor: outlined ? AppColors.primary : Colors.white,
            side: const BorderSide(color: AppColors.primary),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          child: loading
              ? const SizedBox.square(dimension: 22, child: CircularProgressIndicator(strokeWidth: 2))
              : Text(text),
        ),
      );
}

class AppField extends StatelessWidget {
  final String hint;
  final IconData icon;
  final TextEditingController controller;
  final bool obscure;
  final VoidCallback? onEye;
  const AppField(this.hint, this.icon, this.controller,
      {super.key, this.obscure = false, this.onEye});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: TextField(
          controller: controller,
          obscureText: obscure,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon),
            suffixIcon: onEye == null
                ? null
                : IconButton(
                    onPressed: onEye,
                    icon: Icon(obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined)),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      );
}

class Message extends StatelessWidget {
  final String title, subtitle;
  final VoidCallback? onRetry;
  const Message(this.title, this.subtitle, {super.key, this.onRetry});

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(onRetry == null ? Icons.menu_book : Icons.error_outline,
                size: 40, color: AppColors.primary),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(subtitle, style: greyStyle, textAlign: TextAlign.center),
            if (onRetry != null) TextButton(onPressed: onRetry, child: const Text('Retry')),
          ]),
        ),
      );
}
