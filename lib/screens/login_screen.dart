import 'package:flutter/cupertino.dart';

import 'menu_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 650));

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      CupertinoPageRoute<void>(builder: (_) => const MenuScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF101828),
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const _AppBadge(),
                const SizedBox(height: 24),
                const Text(
                  'GestorApp',
                  style: TextStyle(
                    color: CupertinoColors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Laboratorio con widgets Cupertino',
                  style: TextStyle(
                    color: CupertinoColors.systemGrey,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 36),
                _LoginPanel(
                  emailController: _emailController,
                  passwordController: _passwordController,
                  obscurePassword: _obscurePassword,
                  onTogglePassword: () {
                    setState(() => _obscurePassword = !_obscurePassword);
                  },
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton.filled(
                    borderRadius: BorderRadius.circular(14),
                    onPressed: _isLoading ? null : _login,
                    child: _isLoading
                        ? const CupertinoActivityIndicator(
                            color: CupertinoColors.white,
                          )
                        : const Text('Iniciar sesion'),
                  ),
                ),
                const SizedBox(height: 18),
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {},
                  child: const Text('Olvide mi contrasena'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LoginPanel extends StatelessWidget {
  const _LoginPanel({
    required this.emailController,
    required this.passwordController,
    required this.obscurePassword,
    required this.onTogglePassword,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool obscurePassword;
  final VoidCallback onTogglePassword;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: CupertinoColors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: CupertinoColors.white.withValues(alpha: 0.10),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            CupertinoTextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              placeholder: 'Correo electronico',
              prefix: const Padding(
                padding: EdgeInsets.only(left: 12),
                child: Icon(CupertinoIcons.mail, size: 20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: _inputDecoration(),
            ),
            const SizedBox(height: 14),
            CupertinoTextField(
              controller: passwordController,
              obscureText: obscurePassword,
              placeholder: 'Contrasena',
              prefix: const Padding(
                padding: EdgeInsets.only(left: 12),
                child: Icon(CupertinoIcons.lock, size: 20),
              ),
              suffix: CupertinoButton(
                minimumSize: Size.zero,
                padding: const EdgeInsets.only(right: 10),
                onPressed: onTogglePassword,
                child: Icon(
                  obscurePassword ? CupertinoIcons.eye : CupertinoIcons.eye_slash,
                  size: 20,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: _inputDecoration(),
            ),
          ],
        ),
      ),
    );
  }

  BoxDecoration _inputDecoration() {
    return BoxDecoration(
      color: CupertinoColors.black.withValues(alpha: 0.18),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: CupertinoColors.white.withValues(alpha: 0.12),
      ),
    );
  }
}

class _AppBadge extends StatelessWidget {
  const _AppBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 94,
      height: 94,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFF0A84FF), Color(0xFF64D2FF)],
        ),
        boxShadow: [
          BoxShadow(
            color: CupertinoColors.activeBlue.withValues(alpha: 0.35),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: const Icon(
        CupertinoIcons.person_crop_circle_fill,
        color: CupertinoColors.white,
        size: 52,
      ),
    );
  }
}
