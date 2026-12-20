import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shopforge_demo/app/di/service_locator.dart';
import 'package:shopforge_demo/common/resources/app_resources.dart';
import 'package:shopforge_demo/common/widgets/theme_switch_icon.dart';
import 'package:shopforge_demo/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:shopforge_demo/features/auth/presentation/cubit/auth_state.dart';
import 'package:shopforge_demo/features/auth/presentation/widgets/auth_widget.dart';
import 'package:shopforge_demo/routes/app_routes.dart';

/// Screen 1: Login page authenticating against DummyJSON `/auth/login`.
class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthCubit>(
      create: (_) => sl<AuthCubit>(),
      child: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          switch (state) {
            case AuthLoaded():
              context.go(AppRoutes.products);
            case AuthError(:final message):
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                  backgroundColor: AppColors.red,
                ),
              );
            case AuthInitial() || AuthLoading():
              break;
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text(AppStrings.title),
            actions: const [ThemeSwitchIcon()],
          ),
          body: const AuthWidget(),
        ),
      ),
    );
  }
}
