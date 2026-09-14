import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/glass_card.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              ShaderMask(
                shaderCallback: (bounds) => AppColors.heroGradient.createShader(bounds),
                child: const Text(
                  'Welcome back',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: Colors.white),
                ),
              ),
              const SizedBox(height: 6),
              const Text('Sign in to continue your streak.', style: TextStyle(fontSize: 15, color: Colors.grey)),
              const SizedBox(height: 32),
              const _EmailField(),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pushReplacementNamed('/dashboard'),
                style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(56)),
                child: const Text('Continue with Email'),
              ),
              const SizedBox(height: 14),
              _SocialButton(
                icon: Icons.sms_rounded,
                label: 'Continue with Mobile (OTP)',
                onTap: () {},
              ),
              const SizedBox(height: 12),
              _SocialButton(icon: Icons.g_mobiledata_rounded, label: 'Continue with Google', onTap: () {}),
              const SizedBox(height: 12),
              _SocialButton(icon: Icons.apple_rounded, label: 'Continue with Apple', onTap: () {}),
              const Spacer(),
              Center(
                child: TextButton(
                  onPressed: () => Navigator.of(context).pushNamed('/signup'),
                  child: const Text("Don't have an account? Create one"),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmailField extends StatelessWidget {
  const _EmailField();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        TextField(decoration: InputDecoration(hintText: 'Email address', prefixIcon: Icon(Icons.email_outlined))),
        SizedBox(height: 14),
        TextField(
          obscureText: true,
          decoration: InputDecoration(hintText: 'Password', prefixIcon: Icon(Icons.lock_outline_rounded)),
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _SocialButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      radius: 18,
      child: Row(
        children: [
          Icon(icon, size: 22),
          const SizedBox(width: 14),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
