import 'package:flutter/material.dart';
import '../../widgets/input_field.dart';
import '../../widgets/custom_button.dart';
import '../../routes/app_routes.dart';
import '../../core/constants/strings.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.verifyOtp),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Enter the OTP sent to your registered mobile/email',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            const InputField(
              label: AppStrings.otp,
            ),
            const SizedBox(height: 30),
            CustomButton(
              text: AppStrings.verifyOtp,
              onPressed: () {
                // Temporary navigation after OTP verification
                Navigator.pushReplacementNamed(context, '/adminDashboard');
              },
            ),
          ],
        ),
      ),
    );
  }
}
