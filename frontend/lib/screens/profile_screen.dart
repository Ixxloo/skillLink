import 'package:flutter/material.dart';
import 'package:flutterproject/models/skills.dart';
import 'package:flutterproject/models/tasks.dart';
import 'package:flutterproject/models/users.dart';
import 'package:flutterproject/screens/auth_screen.dart';
import 'package:flutterproject/screens/welcome_screen.dart';
import 'package:flutterproject/store/app_store.dart';
import 'package:flutterproject/theme/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  final AppStore store;
  final VoidCallback onChanged;

  const ProfileScreen({
    super.key,
    required this.store,
    required this.onChanged,
  });

  void _openAuth(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (authContext) => AuthScreen(
          store: store,
          onSuccess: () {
            onChanged();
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
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      border: _buildBorder(),
      enabledBorder: _buildBorder(),
      focusedBorder: _buildBorder(color: AppColors.primary, width: 1.8),
    );
  }

  Widget _buildAvatar(String? imageURL, {double radius = 24}) {
    final path = imageURL?.trim() ?? '';

    if (path.isEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: AppColors.secondary,
        child: const Icon(Icons.person, color: AppColors.primary),
      );
    }

    final Widget imageWidget =
    (path.startsWith('http://') || path.startsWith('https://'))
        ? Image.network(
      path,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => const Icon(
        Icons.person,
        color: AppColors.primary,
      ),
    )
        : Image.asset(
      path,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => const Icon(
        Icons.person,
        color: AppColors.primary,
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

  Widget _buildContactDrawer(BuildContext context, UserModel? user) {
    const supportEmail = 'support@skilllink.app';
    const supportPhone = '+962 7 0000 0000';
    const supportLocation = 'Amman, Jordan';

    return Drawer(
      backgroundColor: AppColors.background,
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: AppColors.secondary.withValues(alpha: 0.45),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.primary,
                    child: const Icon(
                      Icons.support_agent_outlined,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Contact & Support',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),
                ],
              ),
            ),
            const ListTile(
              leading: Icon(Icons.email_outlined, color: AppColors.primary),
              title: Text(
                'Email',
                style: TextStyle(
                  color: AppColors.text,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                supportEmail,
                style: TextStyle(color: AppColors.text),
              ),
            ),
            const ListTile(
              leading: Icon(Icons.phone_outlined, color: AppColors.primary),
              title: Text(
                'Phone',
                style: TextStyle(
                  color: AppColors.text,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                supportPhone,
                style: TextStyle(color: AppColors.text),
              ),
            ),
            const ListTile(
              leading: Icon(
                Icons.location_on_outlined,
                color: AppColors.primary,
              ),
              title: Text(
                'Location',
                style: TextStyle(
                  color: AppColors.text,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                supportLocation,
                style: TextStyle(color: AppColors.text),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _editProfileDialog(BuildContext context, UserModel user) {
    final nameController = TextEditingController(text: user.name);
    final emailController = TextEditingController(text: user.email);
    final bioController = TextEditingController(text: user.bio);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Edit Profile',
            style: TextStyle(color: AppColors.text, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nameController,
                  decoration: _buildDecoration(
                    label: 'Name',
                    hint: 'Enter your name',
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: _buildDecoration(
                    label: 'Email',
                    hint: 'Enter your email',
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: bioController,
                  maxLength: 150,
                  minLines: 2,
                  maxLines: 4,
                  keyboardType: TextInputType.multiline,
                  decoration: _buildDecoration(
                    label: 'Bio',
                    hint: 'Enter bio',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              style: TextButton.styleFrom(foregroundColor: AppColors.text),
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                if (nameController.text.trim().isEmpty) return;
                if (emailController.text.trim().isEmpty ||
                    !emailController.text.contains('@')) {
                  return;
                }
                store.updateCurrentUser(
                  name: nameController.text,
                  email: emailController.text,
                  role: user.role,
                  bio: bioController.text,
                  syncExploreMode: false,
                );
                onChanged();
                Navigator.pop(dialogContext);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _editSkillDialog(BuildContext context, SkillModel skill) {
    final titleController = TextEditingController(text: skill.title);
    final categoryController = TextEditingController(text: skill.category);
    final descController = TextEditingController(text: skill.description);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Edit Skill',
            style: TextStyle(color: AppColors.text, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: titleController,
                  decoration: _buildDecoration(
                    label: 'Title',
                    hint: 'Enter title',
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: categoryController,
                  decoration: _buildDecoration(
                    label: 'Category',
                    hint: 'Enter category',
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: descController,
                  decoration: _buildDecoration(
                    label: 'Description',
                    hint: 'Enter description',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              style: TextButton.styleFrom(foregroundColor: AppColors.text),
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                if (titleController.text.trim().isEmpty) return;
                store.updateMySkill(
                  id: skill.id,
                  title: titleController.text,
                  category: categoryController.text,
                  description: descController.text,
                  imageUrl: skill.imageURL,
                );
                onChanged();
                Navigator.pop(dialogContext);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _editTaskDialog(BuildContext context, TaskModel task) {
    final titleController = TextEditingController(text: task.title);
    final categoryController = TextEditingController(text: task.category);
    final descController = TextEditingController(text: task.description);
    final budgetController =
    TextEditingController(text: task.budget.toString());
    final currencyController=TextEditingController(text: task.currency);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Edit Task',
            style: TextStyle(color: AppColors.text, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: titleController,
                  decoration: _buildDecoration(
                    label: 'Title',
                    hint: 'Enter title',
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: categoryController,
                  decoration: _buildDecoration(
                    label: 'Category',
                    hint: 'Enter category',
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: descController,
                  decoration: _buildDecoration(
                    label: 'Description',
                    hint: 'Enter description',
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: budgetController,
                  keyboardType: TextInputType.number,
                  decoration: _buildDecoration(
                    label: 'Budget (\$)',
                    hint: 'Enter budget',
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: currencyController,
                  textCapitalization: TextCapitalization.characters,
                  decoration: _buildDecoration(
                    label: 'currency',
                    hint: 'eg: USD, EUR, JOD',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              style: TextButton.styleFrom(foregroundColor: AppColors.text),
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                if (titleController.text.trim().isEmpty) return;
                if (currencyController.text.trim().isEmpty) return;
                final updatedBudget =
                    double.tryParse(budgetController.text) ?? task.budget;
                store.updateMyTask(
                  id: task.id,
                  title: titleController.text,
                  category: categoryController.text,
                  description: descController.text,
                  budget: updatedBudget,
                  currency: currencyController.text.trim().toUpperCase(),
                  deadline: task.deadline,
                );
                onChanged();
                Navigator.pop(dialogContext);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = store.currentUser;

    if (user == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        drawer: _buildContactDrawer(context, null),
        appBar: AppBar(
          title: const Text('Profile'),
          backgroundColor: AppColors.text,
          foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                color: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const ListTile(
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
                    'Login or create an account to manage your profile.',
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
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: _buildContactDrawer(context, user),
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: AppColors.text,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: ListView(
          children: [
            Card(
              color: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: _buildAvatar(user.imageURL, radius: 24),
                title: Text(
                  user.name,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  '${user.email}\nRole: ${user.role.name}\n${user.bio}',
                  softWrap: true,
                  style: const TextStyle(color: AppColors.text),
                ),
                isThreeLine: true,
                trailing: IconButton(
                  icon: const Icon(Icons.edit, color: AppColors.primary),
                  onPressed: () => _editProfileDialog(context, user),
                ),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                final newRole = user.role == Role.performer
                    ? Role.requester
                    : Role.performer;
                store.updateCurrentUser(
                  name: user.name,
                  email: user.email,
                  role: newRole,
                  bio: user.bio,
                );
                onChanged();
              },
              child: const Text('Switch Role (Requester / Provider)'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                store.logout();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => WelcomeScreen(store: store),
                  ),
                      (route) => false,
                );
              },
              child: const Text('Log Out'),
            ),
            const SizedBox(height: 16),
            const Text(
              'My Skills',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 6),
            ...store.mySkills.map(
                  (s) => Card(
                color: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  title: Text(
                    s.title,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    s.category,
                    style: const TextStyle(color: AppColors.primary),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: AppColors.primary),
                        onPressed: () => _editSkillDialog(context, s),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          store.removeMySkill(s.id);
                          onChanged();
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'My Tasks',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 6),
            ...store.myTasks.map(
                  (t) => Card(
                color: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  title: Text(
                    t.title,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    '${t.category} • ${t.budget} ${t.currency}',
                    style: const TextStyle(color: AppColors.primary),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: AppColors.primary),
                        onPressed: () => _editTaskDialog(context, t),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          store.removeMyTask(t.id);
                          onChanged();
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}