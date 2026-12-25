import 'dart:math' as math;

import 'package:flutter/material.dart';

const _background = Color(0xFF07090B);
const _card = Color(0xFF14181C);
const _border = Color(0xFF222A2F);
const _mint = Color(0xFF5EF2C0);
const _error = Color(0xFFFF6B6B);
const _muted = Color(0xFF9AA3A8);

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.onLogin});

  final VoidCallback? onLogin;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _id = TextEditingController();
  final _password = TextEditingController();
  late final AnimationController _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 450),
  );

  bool _showPassword = false;
  String? _idError;
  String? _passwordError;

  @override
  void dispose() {
    _id.dispose();
    _password.dispose();
    _shake.dispose();
    super.dispose();
  }

  void _login() {
    final id = _id.text.trim();
    final password = _password.text;
    final validEmail = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

    String? idError;
    String? passwordError;

    if (id.isEmpty) {
      idError = 'Enter your student ID or email.';
    } else if (id.contains('@') && !validEmail.hasMatch(id)) {
      idError = 'Enter a valid email, like name@example.com.';
    }

    if (password.isEmpty) {
      passwordError = 'Enter your password.';
    } else if (password != 'attend123') {
      passwordError = 'Incorrect password. Try again.';
      if (!MediaQuery.of(context).disableAnimations) {
        _shake.forward(from: 0);
      }
    }

    setState(() {
      _idError = idError;
      _passwordError = passwordError;
    });

    if (idError != null || passwordError != null) return;

    FocusScope.of(context).unfocus();
    if (widget.onLogin != null) {
      widget.onLogin!();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login successful.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _header(context),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: _form(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        24,
        MediaQuery.of(context).padding.top + 40,
        24,
        32,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1F6B55), Color(0xFF0D3029), Color(0xFF101A1C)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: const Column(
        children: [
          SizedBox(
            width: 112,
            height: 112,
            child: Stack(
              fit: StackFit.expand,
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: 0.79,
                  strokeWidth: 8,
                  color: _mint,
                  backgroundColor: Colors.white12,
                ),
                Icon(Icons.school_outlined, size: 52, color: Colors.white),
              ],
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Student Attendance\nSystem',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              height: 1.2,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _form() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _field(
          label: 'Student ID or email',
          hint: 'Enter your ID or email',
          controller: _id,
          error: _idError,
          onChanged: () => setState(() => _idError = null),
        ),
        const SizedBox(height: 16),
        AnimatedBuilder(
          animation: _shake,
          builder: (context, child) => Transform.translate(
            offset: Offset(math.sin(_shake.value * math.pi * 4) * 10, 0),
            child: child,
          ),
          child: _field(
            label: 'Password',
            hint: 'Enter your password',
            controller: _password,
            error: _passwordError,
            obscure: !_showPassword,
            onChanged: () => setState(() => _passwordError = null),
            suffix: TextButton(
              onPressed: () => setState(() => _showPassword = !_showPassword),
              child: Text(
                _showPassword ? 'Hide' : 'Show',
                style: const TextStyle(color: _mint),
              ),
            ),
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {},
            child: const Text(
              'Forgot password?',
              style: TextStyle(color: _mint),
            ),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: _login,
          style: FilledButton.styleFrom(
            backgroundColor: _mint,
            foregroundColor: _background,
            minimumSize: const Size.fromHeight(56),
            shape: const StadiumBorder(),
          ),
          child: const Text(
            'Log in',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  Widget _field({
    required String label,
    required String hint,
    required TextEditingController controller,
    required String? error,
    required VoidCallback onChanged,
    bool obscure = false,
    Widget? suffix,
  }) {
    OutlineInputBorder outline(Color color) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: color),
        );

    return TextField(
      controller: controller,
      obscureText: obscure,
      onChanged: (_) => onChanged(),
      onSubmitted: (_) => _login(),
      style: const TextStyle(color: Colors.white),
      cursorColor: _mint,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        errorText: error,
        suffixIcon: suffix,
        filled: true,
        fillColor: _card,
        labelStyle: const TextStyle(color: _muted),
        floatingLabelStyle: TextStyle(color: error == null ? _mint : _error),
        hintStyle: const TextStyle(color: _muted),
        errorStyle: const TextStyle(color: _error),
        enabledBorder: outline(_border),
        focusedBorder: outline(_mint),
        errorBorder: outline(_error),
        focusedErrorBorder: outline(_error),
      ),
    );
  }
}
