import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/router/app_routes.dart';
import '../../../core/app_card.dart';
import '../../../core/app_icon.dart';
import '../../../core/state_widgets.dart';
import '../view_models/auth_view_model.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key, required this.viewModel});

  final AuthViewModel viewModel;

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final success = await widget.viewModel.login(
      login: _loginController.text.trim(),
      password: _passwordController.text,
    );
    if (!mounted) {
      return;
    }
    if (success) {
      showAppToast(
        context,
        title: 'Berhasil Masuk',
        description: 'Selamat datang, ${widget.viewModel.user?.name ?? ''}',
      );
    }
  }

  @override
  Widget build(BuildContext context) => FScaffold(
    childPad: false,
    child: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: ListenableBuilder(
            listenable: widget.viewModel,
            builder: (context, _) => Column(
              crossAxisAlignment: .stretch,
              spacing: 20,
              children: [
                Column(
                  spacing: 8,
                  children: [
                    Image.asset(
                      'assets/images/logo.png',
                      height: 80,
                      width: 80,
                      fit: BoxFit.contain,
                    ),
                    Text(
                      '58 POS',
                      style: context.theme.typography.display.xl2.copyWith(
                        fontWeight: FontWeight.w700,
                        color: context.theme.colors.foreground,
                      ),
                    ),
                    Text(
                      'Masuk untuk mulai bertransaksi dan mengelola toko',
                      style: context.theme.typography.body.xs.copyWith(
                        color: context.theme.colors.mutedForeground,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                if (widget.viewModel.errorMessage != null)
                  FAlert(
                    variant: .destructive,
                    title: const Text('Gagal Masuk'),
                    subtitle: Text(widget.viewModel.errorMessage!),
                  ),
                AppCard(
                  title: const Text('Masuk Akun'),
                  subtitle: const Text('Gunakan email atau nama pengguna terdaftar.'),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: .stretch,
                      spacing: 16,
                      children: [
                        FTextFormField(
                          control: .managed(controller: _loginController),
                          label: const Text('Email atau Nama Pengguna'),
                          hint: 'contoh@58grup.com',
                          autovalidateMode: .onUserInteraction,
                          validator: (value) =>
                              (value == null || value.trim().isEmpty)
                              ? 'Email atau nama pengguna wajib diisi.'
                              : null,
                        ),
                        FTextFormField.password(
                          control: .managed(controller: _passwordController),
                          label: const Text('Kata Sandi'),
                          hint: 'Masukkan kata sandi',
                          autovalidateMode: .onUserInteraction,
                          validator: (value) =>
                              (value == null || value.isEmpty)
                              ? 'Kata sandi wajib diisi.'
                              : null,
                        ),
                        FButton(
                          onPress: widget.viewModel.isLoading ? null : _submit,
                          prefix: widget.viewModel.isLoading
                              ? const FCircularProgress.loader()
                              : const AppIcon(HugeIcons.strokeRoundedLogin01),
                          child: Text(
                            widget.viewModel.isLoading
                                ? 'Memproses...'
                                : 'Masuk',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                FButton(
                  variant: .outline,
                  prefix: const AppIcon(HugeIcons.strokeRoundedShoppingBag01),
                  onPress: () => context.push(AppRoutes.katalog),
                  child: const Text('Katalog Konsumen'),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
