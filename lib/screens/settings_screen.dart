import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_state.dart';

/// Pantalla de ajustes que incluye cambio de tema y credenciales de MetaTrader.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _accountCtrl = TextEditingController();
  final _serverCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final app = context.read<AppState>();
    _accountCtrl.text = app.mtAccount ?? '';
    _serverCtrl.text = app.mtServer ?? '';
    _passwordCtrl.text = app.mtInvestorPassword ?? '';
  }

  @override
  void dispose() {
    _accountCtrl.dispose();
    _serverCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SwitchListTile(
              title: const Text('Dark Mode'),
              value: app.themeMode == ThemeMode.dark,
              onChanged: (_) => app.toggleTheme(),
            ),
            const Divider(),
            TextFormField(
              controller: _accountCtrl,
              decoration: const InputDecoration(labelText: 'MetaTrader Account'),
              keyboardType: TextInputType.number,
              validator: (v) {
                if (v == null || v.isEmpty) return 'Required';
                return int.tryParse(v) == null ? 'Digits only' : null;
              },
            ),
            TextFormField(
              controller: _serverCtrl,
              decoration: const InputDecoration(labelText: 'Server'),
            ),
            TextFormField(
              controller: _passwordCtrl,
              decoration: const InputDecoration(labelText: 'Investor Password'),
              obscureText: true,
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  app
                    ..mtAccount = _accountCtrl.text
                    ..mtServer = _serverCtrl.text
                    ..mtInvestorPassword = _passwordCtrl.text;
                  // TODO: Usar estas credenciales para conectar con la API de MetaTrader y sincronizar datos
                  ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(content: Text('Saved')));
                }
              },
              child: const Text('Save MetaTrader'),
            ),
          ],
        ),
      ),
    );
  }
}
