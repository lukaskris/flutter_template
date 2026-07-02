import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_template/core/constants/app_constants.dart';
import 'package:flutter_template/core/toast/app_toast.dart';
import 'package:flutter_template/core/ui/app_spacing.dart';
import 'package:flutter_template/core/widgets/app_button.dart';
import 'package:flutter_template/core/widgets/app_card.dart';
import 'package:flutter_template/core/widgets/app_scaffold.dart';
import 'package:flutter_template/core/widgets/responsive_page_container.dart';
import 'package:flutter_template/features/auth/domain/entities/user.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_event.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter_template/features/home/presentation/widgets/quick_actions_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout_rounded),
            onPressed: () => _signOut(context),
          ),
        ],
      ),
      body: BlocListener<AuthBloc, AuthState>(
        listenWhen: (previous, current) =>
            previous.status == AuthStatus.authenticated &&
            current.status == AuthStatus.unauthenticated,
        listener: (context, _) => AppToast.success('You have been signed out.'),
        child: SingleChildScrollView(
          child: ResponsivePageContainer(
            verticalPadding: AppSpacing.lg,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _GreetingCard(),
                const SizedBox(height: AppSpacing.lg),
                const _SectionTitle(title: 'Quick actions'),
                const SizedBox(height: AppSpacing.md),
                const QuickActionsSection(),
                const SizedBox(height: AppSpacing.xl),
                AppButton(
                  label: 'Sign out',
                  variant: AppButtonVariant.outlined,
                  leading: const Icon(Icons.logout_rounded),
                  onPressed: () => _signOut(context),
                ),
                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _signOut(BuildContext context) {
    context.read<AuthBloc>().add(const AuthLogoutRequested());
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(
        context,
      ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
    );
  }
}

class _GreetingCard extends StatelessWidget {
  const _GreetingCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return AppCard(
      backgroundColor: colors.primaryContainer,
      borderColor: Colors.transparent,
      child: BlocSelector<AuthBloc, AuthState, User?>(
        selector: (state) => state.user,
        builder: (context, user) {
          final name = user?.name ?? 'Guest';
          final email = user?.email ?? 'Not signed in';
          return Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: colors.primary,
                foregroundColor: colors.onPrimary,
                child: Text(
                  name.isNotEmpty ? name.substring(0, 1).toUpperCase() : '?',
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome, $name',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      email,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onPrimaryContainer.withValues(
                          alpha: 0.85,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
