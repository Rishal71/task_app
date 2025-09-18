import 'package:flutter/material.dart';
import 'package:task_app/common/widgets/textFormField.dart';
import 'package:task_app/service/auth_service.dart';
import 'package:task_app/feature/home/home_page.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  // controllers + form key
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  // login function inside widget
  Future<void> _login(BuildContext context) async {
    if (_formKey.currentState?.validate() ?? false) {
      final email = _emailCtrl.text.trim();
      final password = _passCtrl.text.trim();

      final token = await AuthService().login(email, password);

      if (token != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Login successful ✅")),
        );
 
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage()));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Login failed ❌")),
        );
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF27643E);
    const double sidePadding = 20.0;
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: sidePadding, vertical: 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 8),
                        const Text(
                          'Login Or Register To Book\nYour Appointments',
                        ),
                        const SizedBox(height: 28),
                        // ✅ Form
                        Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              CustomTextField(
                                controller: _emailCtrl,
                                hintText: 'Enter your email',
                                labelText: 'Email',
                                validator: (v) {
                                  if (v == null || v.trim().isEmpty) {
                                    return 'Please enter email';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 22),
                              CustomTextField(
                                controller: _passCtrl,
                                hintText: 'Enter password',
                                labelText: 'Password',
                                obscureText: true,
                                validator: (v) {
                                  if (v == null || v.trim().isEmpty) {
                                    return 'Please enter password';
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 36),
                        // ✅ Login button
                        SizedBox(
                          height: 64,
                          child: ElevatedButton(
                            onPressed: () => _login(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryGreen,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              elevation: 2,
                            ),
                            child: const Text(
                              'Login',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                        const Spacer(),
                        // Terms
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          child: Center(
                            child: RichText(
                              textAlign: TextAlign.center,
                              text: const TextSpan(
                                children: [
                                  TextSpan(
                                    text:
                                        'By creating or logging into an account you are agreeing\nwith our ',
                                  ),
                                  TextSpan(
                                    text: 'Terms and Conditions',
                                    style: TextStyle(
                                      color: Colors.blue,
                                      decoration: TextDecoration.underline,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  TextSpan(text: ' and '),
                                  TextSpan(
                                    text: 'Privacy Policy.',
                                    style: TextStyle(
                                      color: Colors.blue,
                                      decoration: TextDecoration.underline,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
