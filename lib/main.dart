import 'package:flutter/material.dart';

const _blue = Color(0xFF2196F3);
const _green = Color(0xFF62C66A);

void main() => runApp(const RegistrationApp());

class RegistrationApp extends StatelessWidget {
  const RegistrationApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Register Page',
    theme: ThemeData(
      useMaterial3: false,
      colorScheme: ColorScheme.fromSeed(seedColor: _blue),
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: _blue,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 2,
      ),
    ),
    home: const RegisterPage(),
  );
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _story = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _phoneFocus = FocusNode();
  String? _country;
  bool _showPassword = false;
  bool _showConfirm = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _story.dispose();
    _password.dispose();
    _confirm.dispose();
    _phoneFocus.dispose();
    super.dispose();
  }

  void _clear(TextEditingController controller) {
    controller.clear();
    setState(() {});
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text(
          'Registration Successful',
          style: TextStyle(color: _green),
        ),
        content: Text(
          '${_name.text.trim()} is now a verified account',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              _formKey.currentState?.reset();
              for (final controller in [
                _name,
                _phone,
                _email,
                _story,
                _password,
                _confirm,
              ]) {
                controller.clear();
              }
              setState(() => _country = null);
            },
            child: const Text('Add new user', style: TextStyle(color: _green)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => UserInfoPage(
                    name: _name.text.trim(),
                    phone: _phone.text.trim(),
                    country: _country!,
                  ),
                ),
              );
            },
            child: const Text('Verified', style: TextStyle(color: _green)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register Page')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          children: [
            _outlinedField(
              controller: _name,
              label: 'Full Name *',
              hint: 'What do people call you?',
              icon: Icons.person,
              requiredMessage: 'Please enter your full name',
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 14),
            _outlinedField(
              controller: _phone,
              focusNode: _phoneFocus,
              label: 'Phone Number *',
              hint: 'Phone Number *',
              icon: Icons.phone,
              keyboardType: TextInputType.phone,
              requiredMessage: 'Please enter your phone number',
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter your phone number';
                }
                final digits = value.replaceAll(RegExp(r'\D'), '');
                if (digits.length < 10) return 'Enter a valid phone number';
                return null;
              },
            ),
            const Padding(
              padding: EdgeInsets.only(left: 16, top: 8, bottom: 20),
              child: Text(
                'Phone format: (XXX)XXX-XXXX',
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ),
            _iconRow(
              Icons.email,
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: 'Email Address',
                  border: UnderlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 16,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) return null;
                  if (!RegExp(
                    r'^[^\s@]+@[^\s@]+\.[^\s@]+$',
                  ).hasMatch(value.trim())) {
                    return 'Enter a valid email address';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: 16),
            _iconRow(
              Icons.map,
              DropdownButtonFormField<String>(
                key: ValueKey(_country),
                initialValue: _country,
                decoration: const InputDecoration(
                  hintText: 'Country?',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 17,
                  ),
                ),
                items: const ['Russia', 'USA', 'Germany', 'France']
                    .map(
                      (country) => DropdownMenuItem(
                        value: country,
                        child: Text(country),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _country = value),
                validator: (value) =>
                    value == null ? 'Please select a country' : null,
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _story,
              minLines: 4,
              maxLines: 5,
              maxLength: 180,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                hintText: 'Life story',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.all(16),
                helperText: 'Keep it short, this is just a demo',
              ),
            ),
            const SizedBox(height: 20),
            _iconRow(
              Icons.security,
              TextFormField(
                controller: _password,
                obscureText: !_showPassword,
                keyboardType: TextInputType.number,
                maxLength: 16,
                decoration: InputDecoration(
                  hintText: 'Password',
                  counterText: '${_password.text.length}/8',
                  border: const UnderlineInputBorder(),
                  suffixIcon: IconButton(
                    tooltip: _showPassword ? 'Hide password' : 'Show password',
                    onPressed: () =>
                        setState(() => _showPassword = !_showPassword),
                    icon: Icon(
                      _showPassword ? Icons.visibility_off : Icons.visibility,
                    ),
                  ),
                ),
                onChanged: (_) => setState(() {}),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a password';
                  }
                  if (value.length < 8) {
                    return 'Password must be at least 8 characters';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: 18),
            _iconRow(
              Icons.edit,
              TextFormField(
                controller: _confirm,
                obscureText: !_showConfirm,
                keyboardType: TextInputType.number,
                maxLength: 16,
                decoration: InputDecoration(
                  hintText: 'Confirm Password',
                  counterText: '${_confirm.text.length}/8',
                  border: const UnderlineInputBorder(),
                  suffixIcon: IconButton(
                    tooltip: _showConfirm ? 'Hide password' : 'Show password',
                    onPressed: () =>
                        setState(() => _showConfirm = !_showConfirm),
                    icon: Icon(
                      _showConfirm ? Icons.visibility_off : Icons.visibility,
                    ),
                  ),
                ),
                onChanged: (_) => setState(() {}),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please confirm your password';
                  }
                  if (value != _password.text) return 'Passwords do not match';
                  return null;
                },
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _green,
                  foregroundColor: Colors.white,
                  shape: const RoundedRectangleBorder(),
                ),
                child: const Text(
                  'Submit Form',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconRow(IconData icon, Widget child) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        width: 48,
        child: Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Icon(icon, color: Colors.grey),
        ),
      ),
      Expanded(child: child),
    ],
  );

  Widget _outlinedField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required String requiredMessage,
    String? Function(String?)? validator,
    FocusNode? focusNode,
    TextInputType? keyboardType,
    TextCapitalization textCapitalization = TextCapitalization.none,
  }) => TextFormField(
    controller: controller,
    focusNode: focusNode,
    keyboardType: keyboardType,
    textCapitalization: textCapitalization,
    decoration: InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon),
      suffixIcon: IconButton(
        tooltip: 'Clear',
        onPressed: () => _clear(controller),
        icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: const BorderSide(color: Colors.black87, width: 1.4),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: const BorderSide(color: _blue, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 18),
    ),
    validator:
        validator ??
        (value) =>
            value == null || value.trim().isEmpty ? requiredMessage : null,
  );
}

class UserInfoPage extends StatelessWidget {
  const UserInfoPage({
    super.key,
    required this.name,
    required this.phone,
    required this.country,
  });

  final String name;
  final String phone;
  final String country;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('User Info'),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => Navigator.pop(context),
      ),
    ),
    body: Padding(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
      child: Card(
        elevation: 1,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Icon(Icons.person, color: Colors.black),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Text(name, style: const TextStyle(fontSize: 16)),
                  ),
                  Text(country, style: const TextStyle(color: Colors.black54)),
                ],
              ),
              const SizedBox(height: 42),
              Row(
                children: [
                  const Icon(Icons.phone, color: Colors.black),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Text(phone, style: const TextStyle(fontSize: 16)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
