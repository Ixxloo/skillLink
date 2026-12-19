import 'package:flutter/material.dart';
import 'package:flutterproject/store/app_store.dart';
import 'package:flutterproject/theme/app_colors.dart';

class AuthScreen extends StatefulWidget {
  final AppStore store;
  final VoidCallback onSuccess;

  const AuthScreen({super.key, required this.store, required this.onSuccess});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _bioController = TextEditingController();

  bool _isLogin = true;
  String _role = 'job requester';
  String? _errorMessage;
  bool hidenSP = true;
  bool hidenSCP = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  OutlineInputBorder _buildBorder({Color? color, double width = 1.2}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: color ?? AppColors.text.withValues(alpha: 0.25),
        width: width,
      ),
    );
  }

  InputDecoration _buildDecoration({
    required String label,
    required String hint,
    required IconData prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      filled: true,
      fillColor: AppColors.card,
      prefixIcon: Icon(prefixIcon, color: AppColors.primary),
      suffixIcon: suffixIcon,
      border: _buildBorder(),
      enabledBorder: _buildBorder(),
      focusedBorder: _buildBorder(color: AppColors.primary, width: 1.8),
      errorBorder: _buildBorder(color: Colors.red, width: 1.4),
      focusedErrorBorder: _buildBorder(color: Colors.red, width: 1.8),
    );
  }

  void _switchMode(bool isLogin) {
    setState(() {
      _isLogin = isLogin;
      _errorMessage = null;
      hidenSP = true;
      hidenSCP = true;
      _passwordController.clear();
      _confirmPasswordController.clear();
    });
    _formKey.currentState?.reset();
  }

  void _submit() {
    setState(() => _errorMessage = null);
    if (!_formKey.currentState!.validate()) return;

    if (_isLogin) {
      final isValid = widget.store.login(
        email: _emailController.text,
        password: _passwordController.text,
      );

      if (!isValid) {
        setState(() {
          _errorMessage = 'Invalid email or password';
        });
        return;
      }

      widget.onSuccess();
    } else {
      try {
        widget.store.signUp(
          name: _nameController.text,
          email: _emailController.text,
          password: _passwordController.text,
          role: _role,
          bio: _bioController.text,
        );
        widget.onSuccess();
      } catch (e) {
        setState(() {
          _errorMessage = e.toString().replaceFirst('Bad state: ', '');
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(_isLogin ? 'Login' : 'Sign Up'),
        backgroundColor: AppColors.header,
        foregroundColor: AppColors.onHeader,
      ),
      body: Padding(
        padding: EdgeInsets.all(14.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isLogin
                            ? AppColors.primary
                            : AppColors.secondary,
                        foregroundColor: _isLogin
                            ? Colors.white
                            : AppColors.text,
                      ),
                      onPressed: () => _switchMode(true),
                      child: Text('Login'),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: !_isLogin
                            ? AppColors.primary
                            : AppColors.secondary,
                        foregroundColor: !_isLogin
                            ? Colors.white
                            : AppColors.text,
                      ),
                      onPressed: () => _switchMode(false),
                      child: Text('Sign Up'),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              if (!_isLogin) ...[
                TextFormField(
                  controller: _nameController,
                  decoration: _buildDecoration(
                    label: 'Full Name',
                    hint: 'Enter your name',
                    prefixIcon: Icons.person_outline,
                  ),
                  validator: (val) =>
                  (val == null || val.trim().isEmpty) ? 'Enter name' : null,
                ),
                SizedBox(height: 12),
              ],
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: _buildDecoration(
                  label: 'Email',
                  hint: 'Enter your email',
                  prefixIcon: Icons.email_outlined,
                ),
                validator: (val) {
                  if (val == null || val.trim().isEmpty || !val.contains('@')) {
                    return 'Enter a valid email';
                  }
                  return null;
                },
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: _passwordController,
                obscureText: hidenSP,
                decoration: _buildDecoration(
                  label: 'Password',
                  hint: 'Enter your password',
                  prefixIcon: Icons.lock_outline,
                  suffixIcon: IconButton(
                    icon: hidenSP
                        ? Icon(Icons.visibility_off)
                        : Icon(Icons.visibility),
                    onPressed: () {
                      setState(() {
                        hidenSP = !hidenSP;
                      });
                    },
                  ),
                ),
                validator: (val) {
                  if (val == null || val.length < 8) {
                    return 'Password must be at least 8 characters';
                  }
                  return null;
                },
              ),
              if (!_isLogin) ...[
                SizedBox(height: 12),
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: hidenSCP,
                  decoration: _buildDecoration(
                    label: 'Confirm Password',
                    hint: 'Re-enter your password',
                    prefixIcon: Icons.lock_reset_outlined,
                    suffixIcon: IconButton(
                      icon: hidenSCP
                          ? Icon(Icons.visibility_off)
                          : Icon(Icons.visibility),
                      onPressed: () {
                        setState(() {
                          hidenSCP = !hidenSCP;
                        });
                      },
                    ),
                  ),
                  validator: (val) {
                    if (val != _passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Text('Role: '),
                    Radio<String>(
                      value: 'job requester',
                      groupValue: _role,
                      activeColor: AppColors.primary,
                      onChanged: (val) => setState(() => _role = val!),
                    ),
                    Text('Requester'),
                    Radio<String>(
                      value: 'skill provider',
                      groupValue: _role,
                      activeColor: AppColors.primary,
                      onChanged: (val) => setState(() => _role = val!),
                    ),
                    Text('Provider'),
                  ],
                ),
                SizedBox(height: 6),
                TextFormField(
                  controller: _bioController,
                  maxLength: 150,
                  minLines: 2,
                  maxLines: 4,
                  keyboardType: TextInputType.multiline,
                  decoration: _buildDecoration(
                    label: 'Bio',
                    hint: 'Short description about you',
                    prefixIcon: Icons.info_outline,
                  ),
                ),
              ],
              if (_errorMessage != null) ...[
                SizedBox(height: 10),
                Text(_errorMessage!, style: TextStyle(color: Colors.red)),
              ],
              SizedBox(height: 18),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _submit,
                child: Text(_isLogin ? 'Login' : 'Create Account'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}