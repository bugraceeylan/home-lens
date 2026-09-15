import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:home_lens/core/di/injection.dart';
import 'package:home_lens/core/extensions/app_padding_ext.dart';
import 'package:home_lens/core/router/app_router.gr.dart';
import 'package:home_lens/features/auth/viewmodels/auth_viewmodel.dart';
import 'package:home_lens/features/auth/widgets/auth_form.dart';

@RoutePage()
class AuthView extends StatefulWidget {
  const AuthView({super.key});

  @override
  State<AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<AuthView> {
  late final AuthViewModel _viewModel;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _viewModel = getIt<AuthViewModel>();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    final didLogin = await _viewModel.login(
      email: _emailController.text,
      password: _passwordController.text,
    );
    if (!didLogin || !mounted) return;
    await context.router.replaceAll([const MainRoute()]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Observer(
          builder: (_) => AuthForm(
            emailController: _emailController,
            passwordController: _passwordController,
            isLoading: _viewModel.isLoading,
            errorMessage: _viewModel.errorMessage,
            onSubmit: _onSubmit,
          ).symmetric(h: 24),
        ),
      ),
    );
  }
}
