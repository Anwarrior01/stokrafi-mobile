import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../data/api_client.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_theme.dart';
import '../domain/business_types.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _businessName = TextEditingController();
  String _businessType = BusinessTypes.all.first;
  bool _busy = false;

  Future<void> _submit() async {
    setState(() => _busy = true);
    try {
      await context.read<AppState>().registerManager(
            firstName: _firstName.text.trim(),
            lastName: _lastName.text.trim(),
            email: _email.text.trim(),
            password: _password.text,
            businessName: _businessName.text.trim(),
            templateKey: BusinessTypes.displayToKey[_businessType]!,
          );
      if (mounted) Navigator.of(context).pop(); // back to Splash -> AppNav
    } on ApiException catch (_) {
      // errorMessage surfaced via provider watch.
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: Text(t.text('register'))),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(t.text('managerSignup'),
                    style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 20),
                TextField(
                  controller: _firstName,
                  decoration: InputDecoration(labelText: t.text('firstName')),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _lastName,
                  decoration: InputDecoration(labelText: t.text('lastName')),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(labelText: t.text('email')),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _password,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: t.text('password'),
                    helperText: 'Uppercase + lowercase + number, min 8',
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _businessName,
                  decoration: InputDecoration(labelText: t.text('businessName')),
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  value: _businessType,
                  decoration:
                      InputDecoration(labelText: t.text('businessType')),
                  items: BusinessTypes.all
                      .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                      .toList(),
                  onChanged: (v) => setState(() => _businessType = v!),
                ),
                const SizedBox(height: 12),
                if (state.errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(state.errorMessage!,
                        style: TextStyle(color: AppColors.danger)),
                  ),
                FilledButton(
                  onPressed: _busy ? null : _submit,
                  child: _busy
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(t.text('continue')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
