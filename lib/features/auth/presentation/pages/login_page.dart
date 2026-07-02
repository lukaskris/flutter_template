import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_template/core/constants/app_constants.dart';
import 'package:flutter_template/core/toast/app_toast.dart';
import 'package:flutter_template/core/ui/app_spacing.dart';
import 'package:flutter_template/core/ui/context_extensions.dart';
import 'package:flutter_template/core/utils/validators.dart';
import 'package:flutter_template/core/widgets/app_button.dart';
import 'package:flutter_template/core/widgets/app_card.dart';
import 'package:flutter_template/core/widgets/app_password_field.dart';
import 'package:flutter_template/core/widgets/app_scaffold.dart';
import 'package:flutter_template/core/widgets/app_text_field.dart';
import 'package:flutter_template/core/widgets/responsive_page_container.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_event.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter_template/features/auth/presentation/widgets/login_logo.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _rememberMe = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  bool get _isFormValid {
    return AppValidators.email(_emailController.text) == null &&
        AppValidators.password(_passwordController.text) == null;
  }

  void _submit() {
    context.unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthBloc>().add(
      AuthLoginRequested(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        rememberMe: _rememberMe,
      ),
    );
  }

  void _fillDemoCredentials() {
    _emailController.text = AppConstants.demoEmail;
    _passwordController.text = AppConstants.demoPassword;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppScaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: _onAuthStatusChanged,
        child: CenteredFormContainer(
          child: AppForm(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Center(child: LoginLogo(size: 80)),
                  const SizedBox(height: AppSpacing.xl),
                  Text(
                    'Welcome back',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Sign in to continue to ${AppConstants.appName}.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  AppCard(
                    backgroundColor: theme.colorScheme.surface,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _EmailField(
                          controller: _emailController,
                          focusNode: _emailFocus,
                          onChanged: (_) => setState(() {}),
                          onSubmitted: (_) => _passwordFocus.requestFocus(),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        AppPasswordField(
                          controller: _passwordController,
                          focusNode: _passwordFocus,
                          hint: 'Enter your password',
                          prefixIcon: const Icon(Icons.lock_outline_rounded),
                          validator: AppValidators.password,
                          onChanged: (_) => setState(() {}),
                          onFieldSubmitted: (_) => _submit(),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        _RememberMeRow(
                          value: _rememberMe,
                          onChanged: (value) =>
                              setState(() => _rememberMe = value),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  BlocBuilder<AuthBloc, AuthState>(
                    buildWhen: (previous, current) =>
                        previous.isSubmitting != current.isSubmitting,
                    builder: (context, state) {
                      return AppButton(
                        label: 'Sign in',
                        isLoading: state.isSubmitting,
                        onPressed: _isFormValid ? _submit : null,
                        trailing: const Icon(Icons.arrow_forward_rounded),
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  _DemoCredentialsHint(onTap: _fillDemoCredentials),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onAuthStatusChanged(BuildContext context, AuthState state) {
    switch (state.status) {
      case AuthStatus.authenticated:
        AppToast.success(
          'Welcome back${state.user != null ? ', ${state.user!.name}' : ''}!',
        );
      case AuthStatus.failure:
        AppToast.error(state.message ?? 'Login failed. Please try again.');
      case AuthStatus.initial:
      case AuthStatus.checking:
      case AuthStatus.unauthenticated:
        break;
    }
  }
}

class _EmailField extends StatelessWidget {
  const _EmailField({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onSubmitted,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: controller,
      focusNode: focusNode,
      label: 'Email',
      hint: 'you@example.com',
      prefixIcon: const Icon(Icons.mail_outline_rounded),
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      textCapitalization: TextCapitalization.none,
      autofillHints: const [AutofillHints.email],
      validator: AppValidators.email,
      onChanged: onChanged,
      onFieldSubmitted: onSubmitted,
    );
  }
}

class _RememberMeRow extends StatelessWidget {
  const _RememberMeRow({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: InkWell(
            onTap: () => onChanged(!value),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Checkbox(value: value, onChanged: (v) => onChanged(v ?? false)),
                Flexible(
                  child: Text('Remember me', style: theme.textTheme.bodyMedium),
                ),
              ],
            ),
          ),
        ),
        TextButton(
          onPressed: () =>
              AppToast.info('Password reset is not configured yet.'),
          child: const Text('Forgot password?'),
        ),
      ],
    );
  }
}

class _DemoCredentialsHint extends StatelessWidget {
  const _DemoCredentialsHint({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        children: [
          Text(
            'Demo credentials',
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            '${AppConstants.demoEmail} · ${AppConstants.demoPassword}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          TextButton.icon(
            onPressed: onTap,
            icon: const Icon(Icons.auto_fix_high_rounded, size: 18),
            label: const Text('Fill demo credentials'),
          ),
        ],
      ),
    );
  }
}
