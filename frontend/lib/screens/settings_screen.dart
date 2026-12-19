import 'package:flutter/material.dart';
import 'package:flutterproject/models/users.dart';
import 'package:flutterproject/screens/auth_screen.dart';
import 'package:flutterproject/store/app_store.dart';
import 'package:flutterproject/theme/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  final AppStore store;
  final VoidCallback onChanged;

  const SettingsScreen({
    super.key,
    required this.store,
    required this.onChanged,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordFormKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _bioController = TextEditingController();

  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  String? _syncedUserId;
  String _syncedName = '';
  String _syncedEmail = '';
  String _syncedBio = '';

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  @override
  void didUpdateWidget(covariant SettingsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final user = widget.store.currentUser;
    if (user == null) {
      if (_syncedUserId != null) _loadUser();
      return;
    }
    if (user.id != _syncedUserId ||
        user.name != _syncedName ||
        user.email != _syncedEmail ||
        user.bio != _syncedBio) {
      _loadUser();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _bioController.dispose();
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _loadUser() {
    final user = widget.store.currentUser;
    _syncedUserId = user?.id;
    _syncedName = user?.name ?? '';
    _syncedEmail = user?.email ?? '';
    _syncedBio = user?.bio ?? '';
    _nameController.text = _syncedName;
    _emailController.text = _syncedEmail;
    _bioController.text = _syncedBio;
  }

  void _openAuth(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (authContext) => AuthScreen(
          store: widget.store,
          onSuccess: () {
            _loadUser();
            widget.onChanged();
            setState(() {});
            Navigator.pop(authContext);
          },
        ),
      ),
    );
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
    IconData? prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      filled: true,
      fillColor: AppColors.card,
      prefixIcon: prefixIcon == null
          ? null
          : Icon(prefixIcon, color: AppColors.primary),
      suffixIcon: suffixIcon,
      border: _buildBorder(),
      enabledBorder: _buildBorder(),
      focusedBorder: _buildBorder(color: AppColors.primary, width: 1.8),
      errorBorder: _buildBorder(color: Colors.red, width: 1.4),
      focusedErrorBorder: _buildBorder(color: Colors.red, width: 1.8),
    );
  }

  Widget _buildAvatar(String? imageURL, {double radius = 36}) {
    final path = imageURL?.trim() ?? '';

    if (path.isEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: AppColors.secondary,
        child: Icon(Icons.person, color: AppColors.primary, size: radius),
      );
    }

    final Widget imageWidget =
    (path.startsWith('http://') || path.startsWith('https://'))
        ? Image.network(
      path,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Icon(
        Icons.person,
        color: AppColors.primary,
        size: radius,
      ),
    )
        : Image.asset(
      path,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Icon(
        Icons.person,
        color: AppColors.primary,
        size: radius,
      ),
    );

    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.secondary,
      child: ClipOval(
        child: SizedBox(
          width: radius * 2,
          height: radius * 2,
          child: imageWidget,
        ),
      ),
    );
  }

  void _saveProfile() {
    if (!_formKey.currentState!.validate()) return;
    final user = widget.store.currentUser;
    if (user == null) return;

    widget.store.updateCurrentUser(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      role: user.role,
      bio: _bioController.text.trim(),
      syncExploreMode: false,
    );
    _loadUser();
    widget.onChanged();
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated successfully')),
    );
  }

  void _changePassword() {
    if (!_passwordFormKey.currentState!.validate()) return;
    final user = widget.store.currentUser;
    if (user == null) return;

    final currentPass = _currentPasswordController.text;
    final newPass = _newPasswordController.text;

    if (currentPass != user.password) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Current password is incorrect')),
      );
      return;
    }

    widget.store.updateCurrentUser(
      name: user.name,
      email: user.email,
      role: user.role,
      bio: user.bio,
      password: newPass,
      syncExploreMode: false,
    );

    _currentPasswordController.clear();
    _newPasswordController.clear();
    _confirmPasswordController.clear();

    widget.onChanged();
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Password changed successfully')),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.text,
        ),
      ),
    );
  }

  Widget _buildAppearanceCard() {
    return Card(
      color: AppColors.card,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: SwitchListTile(
        secondary: Icon(
          widget.store.isDarkMode ? Icons.dark_mode : Icons.light_mode,
          color: AppColors.primary,
        ),
        title: Text(
          'Dark Mode',
          style: TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          widget.store.isDarkMode
              ? 'Dark theme is currently on'
              : 'Light theme is currently on',
          style: TextStyle(color: AppColors.text.withValues(alpha: 0.75)),
        ),
        value: widget.store.isDarkMode,
        activeThumbColor: AppColors.primary,
        onChanged: (value) {
          widget.store.setDarkMode(value);
          widget.onChanged();
          setState(() {});
        },
      ),
    );
  }

  Widget _buildLoggedOutCard(BuildContext context) {
    return Column(
      children: [
        Card(
          color: AppColors.card,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ListTile(
            leading: Icon(
              Icons.person_outline,
              size: 36,
              color: AppColors.primary,
            ),
            title: Text(
              'You are logged out',
              style: TextStyle(
                color: AppColors.text,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              'Login or create an account to edit your profile.',
              style: TextStyle(color: AppColors.text),
            ),
          ),
        ),
        const SizedBox(height: 14),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () => _openAuth(context),
          child: const Text('Login / Sign Up'),
        ),
      ],
    );
  }

  Widget _buildPasswordCard() {
    return Card(
      color: AppColors.card,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _passwordFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Change Password',
                style: TextStyle(
                  color: AppColors.text,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _currentPasswordController,
                obscureText: _obscureCurrent,
                style: TextStyle(color: AppColors.text),
                decoration: _buildDecoration(
                  label: 'Current Password',
                  hint: 'Enter current password',
                  prefixIcon: Icons.lock_outline,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureCurrent ? Icons.visibility_off : Icons.visibility,
                      color: AppColors.primary,
                    ),
                    onPressed: () =>
                        setState(() => _obscureCurrent = !_obscureCurrent),
                  ),
                ),
                validator: (val) => (val == null || val.isEmpty)
                    ? 'Enter current password'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _newPasswordController,
                obscureText: _obscureNew,
                style: TextStyle(color: AppColors.text),
                decoration: _buildDecoration(
                  label: 'New Password',
                  hint: 'At least 8 characters',
                  prefixIcon: Icons.lock_reset,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureNew ? Icons.visibility_off : Icons.visibility,
                      color: AppColors.primary,
                    ),
                    onPressed: () => setState(() => _obscureNew = !_obscureNew),
                  ),
                ),
                validator: (val) {
                  if (val == null || val.length < 8) {
                    return 'Password must be at least 8 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _confirmPasswordController,
                obscureText: _obscureConfirm,
                style: TextStyle(color: AppColors.text),
                decoration: _buildDecoration(
                  label: 'Confirm New Password',
                  hint: 'Re-enter new password',
                  prefixIcon: Icons.verified_user_outlined,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureConfirm ? Icons.visibility_off : Icons.visibility,
                      color: AppColors.primary,
                    ),
                    onPressed: () =>
                        setState(() => _obscureConfirm = !_obscureConfirm),
                  ),
                ),
                validator: (val) {
                  if (val != _newPasswordController.text) {
                    return 'Passwords do not match';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _changePassword,
                child: const Text('Update Password'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileSection(BuildContext context, UserModel user) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          color: AppColors.card,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _buildAvatar(user.imageURL, radius: 36),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.name,
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user.email,
                        style: TextStyle(color: AppColors.text),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Role: ${user.role.name}',
                        style: TextStyle(color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          color: AppColors.card,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Edit Profile Info',
                    style: TextStyle(
                      color: AppColors.text,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _nameController,
                    style: TextStyle(color: AppColors.text),
                    decoration: _buildDecoration(
                      label: 'Name',
                      hint: 'Enter your name',
                      prefixIcon: Icons.person_outline,
                    ),
                    validator: (val) => (val == null || val.trim().isEmpty)
                        ? 'Enter name'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    style: TextStyle(color: AppColors.text),
                    decoration: _buildDecoration(
                      label: 'Email',
                      hint: 'Enter your email',
                      prefixIcon: Icons.email_outlined,
                    ),
                    validator: (val) {
                      if (val == null ||
                          val.trim().isEmpty ||
                          !val.contains('@')) {
                        return 'Enter a valid email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _bioController,
                    maxLength: 150,
                    minLines: 2,
                    maxLines: 4,
                    keyboardType: TextInputType.multiline,
                    style: TextStyle(color: AppColors.text),
                    decoration: _buildDecoration(
                      label: 'Bio',
                      hint: 'Short description about you',
                      prefixIcon: Icons.info_outline,
                    ),
                  ),
                  const SizedBox(height: 4),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _saveProfile,
                    child: const Text('Save Changes'),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        _buildPasswordCard(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.store.currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: AppColors.header,
        foregroundColor: AppColors.onHeader,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: ListView(
          children: [
            _buildSectionTitle('Appearance'),
            _buildAppearanceCard(),
            const SizedBox(height: 20),
            _buildSectionTitle('Profile'),
            const SizedBox(height: 6),
            if (user == null)
              _buildLoggedOutCard(context)
            else
              _buildProfileSection(context, user),
          ],
        ),
      ),
    );
  }
}