import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopforge_demo/common/core/utils/helpers/helpers.dart';
import 'package:shopforge_demo/common/core/utils/validators/app_validators.dart';
import 'package:shopforge_demo/common/resources/app_resources.dart';
import 'package:shopforge_demo/common/resources/multimedia_resources/app_icons.dart';
import 'package:shopforge_demo/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:shopforge_demo/features/auth/presentation/cubit/auth_state.dart';

/// Interactive login form pre-filled with DummyJSON demo credentials.
class AuthWidget extends StatefulWidget {
  const AuthWidget({super.key});

  @override
  State<AuthWidget> createState() => _AuthWidgetState();
}

class _AuthWidgetState extends State<AuthWidget> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _usernameController;
  late final TextEditingController _passwordController;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController(
      text: AppStrings.defaultDemoUsername,
    );
    _passwordController = TextEditingController(
      text: AppStrings.defaultDemoPassword,
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    Helpers.dismissKeyboard();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<AuthCubit>().login(
      username: _usernameController.text,
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.xxl),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(
                  AppIcons.storefront,
                  size: AppSizes.huge,
                  color: colorScheme.primary,
                ),
                AppGaps.h16,
                Text(
                  AppStrings.loginTitle,
                  style: theme.textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                AppGaps.h8,
                Text(
                  AppStrings.loginSubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
                AppGaps.h24,
                Container(
                  padding: const EdgeInsets.all(AppSizes.md),
                  decoration: BoxDecoration(
                    color: AppColors.blueBg,
                    borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                    border: Border.all(
                      color: AppColors.blue,
                      width: AppSizes.borderThin,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        AppIcons.info,
                        size: AppSizes.iconMd,
                        color: AppColors.blue,
                      ),
                      AppGaps.w8,
                      Expanded(
                        child: Text(
                          AppStrings.demoCredentialsBanner,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
                AppGaps.h24,
                TextFormField(
                  controller: _usernameController,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: AppStrings.usernameLabel,
                    hintText: AppStrings.usernameHint,
                    prefixIcon: Icon(AppIcons.person),
                  ),
                  validator: (value) => Validators.requiredField(
                    value,
                    fieldName: AppStrings.usernameLabel,
                  ),
                ),
                AppGaps.h16,
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _submit(),
                  decoration: InputDecoration(
                    labelText: AppStrings.passwordLabel,
                    hintText: AppStrings.passwordHint,
                    prefixIcon: const Icon(AppIcons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? AppIcons.visibilityOff
                            : AppIcons.visibility,
                      ),
                      onPressed: () {
                        setState(() => _obscurePassword = !_obscurePassword);
                      },
                    ),
                  ),
                  validator: Validators.validateLoginPassword,
                ),
                AppGaps.h24,
                BlocBuilder<AuthCubit, AuthState>(
                  builder: (context, state) {
                    final isLoading = state is AuthLoading;
                    return SizedBox(
                      height: AppSizes.buttonHeight,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _submit,
                        child: isLoading
                            ? const SizedBox(
                                width: AppSizes.iconMd,
                                height: AppSizes.iconMd,
                                child: CircularProgressIndicator(
                                  strokeWidth: AppSizes.borderThick,
                                ),
                              )
                            : const Text(AppStrings.signInButton),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
