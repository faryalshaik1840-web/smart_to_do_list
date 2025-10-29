import 'package:flutter/material.dart';

class LoginSignupScreen extends StatefulWidget {
  const LoginSignupScreen({Key? key}) : super(key: key);

  @override
  _LoginSignupScreenState createState() => _LoginSignupScreenState();
}

class _LoginSignupScreenState extends State<LoginSignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLogin = true;
  String? _errorMessage;

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (_emailController.text.contains('@') && _passwordController.text.isNotEmpty) {
        // For this demo we don't persist users. Treat signup the same as login.
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        setState(() => _errorMessage = 'Invalid email or password');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Logo
              Container(
                width: 110,
                height: 110,
                decoration: const BoxDecoration(shape: BoxShape.circle),
                child: Icon(Icons.check_circle_outline, size: 92, color: Colors.blueAccent),
              ),
              const SizedBox(height: 16),
              const Text('Welcome Back', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              const Text('Login to continue', style: TextStyle(color: Colors.black54)),
              const SizedBox(height: 28),

              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Email field
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        hintText: 'your@email.com',
                        prefixIcon: const Padding(
                          padding: EdgeInsets.only(left: 12.0, right: 8.0),
                          child: Icon(Icons.email_outlined, color: Colors.black54),
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                      ),
                      validator: (value) => value == null || value.isEmpty || !value.contains('@') ? 'Enter a valid email' : null,
                    ),
                    const SizedBox(height: 14),

                    // Password field with forgot link
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        hintText: 'Password',
                        prefixIcon: const Padding(
                          padding: EdgeInsets.only(left: 12.0, right: 8.0),
                          child: Icon(Icons.lock_outline, color: Colors.black54),
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                      ),
                      validator: (value) => value == null || value.isEmpty ? 'Enter a password' : null,
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          // Show a simple forgot-password dialog
                          showDialog(
                            context: context,
                            builder: (context) {
                              final fpEmailController = TextEditingController(text: _emailController.text);
                              return AlertDialog(
                                title: const Text('Reset Password'),
                                content: TextField(
                                  controller: fpEmailController,
                                  keyboardType: TextInputType.emailAddress,
                                  decoration: const InputDecoration(hintText: 'Enter your email'),
                                ),
                                actions: [
                                  TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('Password reset link sent to ${fpEmailController.text}')),
                                      );
                                    },
                                    child: const Text('Send'),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        child: const Text('Forgot Password?', style: TextStyle(color: Colors.blueAccent)),
                      ),
                    ),

                    if (_errorMessage != null) ...[
                      const SizedBox(height: 6),
                      Text(_errorMessage!, style: const TextStyle(color: Colors.red)),
                    ],

                    const SizedBox(height: 10),

                    // Gradient rounded login/register button
                    Container(
                      height: 52,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFF4A90E2), Color(0xFF8E2DE2)]),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(30),
                          onTap: _submit,
                          child: Center(
                            child: Text(
                              _isLogin ? 'Login' : 'Create account',
                              style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),
                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text("Don't have an account? ", style: TextStyle(color: Colors.black54)),
                          GestureDetector(
                            onTap: () => setState(() => _isLogin = !_isLogin),
                            child: Text(_isLogin ? 'Sign up' : 'Back to login', style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}