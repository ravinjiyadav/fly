import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'on_boarding_orgnization_list.dart';

enum EmailLoginStep { email, otp }

class EmailLoginScreen extends StatefulWidget {
  const EmailLoginScreen({super.key});

  @override
  State<EmailLoginScreen> createState() => _EmailLoginScreenState();
}

class _EmailLoginScreenState extends State<EmailLoginScreen> {
  EmailLoginStep loginStep = EmailLoginStep.email;
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: loginStep == EmailLoginStep.email
            ? _EmailStep(
                controller: emailController,
                onActionTap: () {
                  setState(() {
                    loginStep = EmailLoginStep.otp;
                  });
                },
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(LucideIcons.flameKindling, size: 48),
                  Gap(16),
                  Text(
                    'Check your mail ?',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  Gap(16),
                  Text(
                    'We have sent a verification code.\n Please check your inbox at ${emailController.text}',
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  Gap(16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: TextFormField(
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        hintText: 'Enter Code',
                      ),
                    ),
                  ),
                  Gap(16),
                  FractionallySizedBox(
                    widthFactor: 0.9,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                          minimumSize: Size.fromHeight(48)),
                      onPressed: () {
                        Navigator.of(context)
                            .pushReplacement(MaterialPageRoute(builder: (_) {
                          return OnBoardingOrganizationList();
                        }));
                      },
                      child: Text('Verify Code'),
                    ),
                  ),
                  Gap(16),
                  TextButton(
                      onPressed: () {
                        setState(() {
                          loginStep = EmailLoginStep.email;
                        });
                      },
                      child: Text('Change Email')),
                ],
              ),
      ),
    );
  }
}

class _EmailStep extends StatelessWidget {
  const _EmailStep({
    super.key,
    required this.controller,
    required this.onActionTap,
  });

  final TextEditingController controller;
  final VoidCallback onActionTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(LucideIcons.flameKindling, size: 48),
        Gap(16),
        Text(
          'What\'s your email address ?',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        Gap(16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextFormField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Enter your email address',
            ),
          ),
        ),
        Gap(16),
        FractionallySizedBox(
          widthFactor: 0.9,
          child: FilledButton(
            style: FilledButton.styleFrom(minimumSize: Size.fromHeight(48)),
            onPressed: onActionTap,
            child: Text('Continue with Email'),
          ),
        ),
      ],
    );
  }
}
