import 'package:flutter/material.dart';
import 'package:flutterproject/models/skills.dart';
import 'package:flutterproject/models/tasks.dart';
import 'package:flutterproject/models/users.dart';
import 'package:flutterproject/screens/auth_screen.dart';
import 'package:flutterproject/screens/settings_screen.dart';
import 'package:flutterproject/screens/welcome_screen.dart';
import 'package:flutterproject/store/app_store.dart';
import 'package:flutterproject/theme/app_colors.dart';
import 'package:flutterproject/data/currencies_data.dart';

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

  void _openSettings(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SettingsScreen(
          store: store,
          onChanged: onChanged,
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
      fillColor: AppColors.card,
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
        child: Icon(Icons.person, color: AppColors.primary),
      );
    }

    final Widget imageWidget =
    (path.startsWith('http://') || path.startsWith('https://'))
        ? Image.network(
      path,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Icon(
        Icons.person,
        color: AppColors.primary,
      ),
    )
        : Image.asset(
      path,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Icon(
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
                    child: Icon(
                      Icons.support_agent_outlined,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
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
            ListTile(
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
            ListTile(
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
            ListTile(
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
          title: Text(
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
                SizedBox(height: 10),
                TextFormField(
                  controller: categoryController,
                  decoration: _buildDecoration(
                    label: 'Category',
                    hint: 'Enter category',
                  ),
                ),
                SizedBox(height: 10),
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
              child: Text('Cancel'),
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
                if (categoryController.text.trim().isEmpty) return;
                if (descController.text.trim().isEmpty) return;
                store.updateMySkill(
                  id: skill.id,
                  title: titleController.text,
                  category: categoryController.text,
                  description: descController.text,
                );
                onChanged();
                Navigator.pop(dialogContext);
              },
              child: Text('Save'),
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
    String selectedCurrency=task.currency;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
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
                SizedBox(height: 10),
                TextFormField(
                  controller: categoryController,
                  decoration: _buildDecoration(
                    label: 'Category',
                    hint: 'Enter category',
                  ),
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: descController,
                  decoration: _buildDecoration(
                    label: 'Description',
                    hint: 'Enter description',
                  ),
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: budgetController,
                  keyboardType: TextInputType.number,
                  decoration: _buildDecoration(
                    label: 'Budget (\$)',
                    hint: 'Enter budget',
                  ),
                ),
                SizedBox(height: 10),
                DropdownButtonFormField<String>(items: currencies, initialValue: selectedCurrency,
                    decoration: _buildDecoration(label: "Currency", hint: "select currency"),
                    onChanged: (s){
                  selectedCurrency=s!;
                })
              ],
            ),
          ),
          actions: [
            TextButton(
              style: TextButton.styleFrom(foregroundColor: AppColors.text),
              onPressed: () => Navigator.pop(dialogContext),
              child: Text('Cancel'),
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
                if (categoryController.text.trim().isEmpty) return;
                if (descController.text.trim().isEmpty) return;
                final updatedBudget =
                    double.tryParse(budgetController.text.trim());
                if (updatedBudget == null || updatedBudget <= 0) return;
                store.updateMyTask(
                  id: task.id,
                  title: titleController.text,
                  category: categoryController.text,
                  description: descController.text,
                  budget: updatedBudget,
                  currency: selectedCurrency,
                  deadline: task.deadline,
                );
                onChanged();
                Navigator.pop(dialogContext);
              },
              child: Text('Save'),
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
          title: Text('Profile'),
          backgroundColor: AppColors.header,
          foregroundColor: AppColors.onHeader,
          actions: [
            IconButton(
              tooltip: 'Settings',
              icon: Icon(Icons.settings_outlined),
              onPressed: () => _openSettings(context),
            ),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.all(14.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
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
                    'Log in or create an account to manage your profile.',
                    style: TextStyle(color: AppColors.text),
                  ),
                ),
              ),
              SizedBox(height: 14),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => _openAuth(context),
                child: Text('Log in / Sign up'),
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
        title: Text('Profile'),
        backgroundColor: AppColors.header,
        foregroundColor: AppColors.onHeader,
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: Icon(Icons.settings_outlined),
            onPressed: () => _openSettings(context),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(14.0),
        child: ListView(
          children: [
            Card(
              color: AppColors.card,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: _buildAvatar(user.imageURL, radius: 24),
                title: Text(
                  user.name,
                  style: TextStyle(
                    color: AppColors.text,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  '${user.email}\nRole: ${user.role.name}\n${user.bio}',
                  softWrap: true,
                  style: TextStyle(color: AppColors.text),
                ),
                isThreeLine: true,

              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 14),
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
              child: Text('Switch Role (Requester / Provider)'),
            ),
            SizedBox(height: 8),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: BorderSide(color: AppColors.primary),
                padding: EdgeInsets.symmetric(vertical: 14),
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
              child: Text('Log out'),
            ),
            SizedBox(height: 16),
            Text(
              'My Skills',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
            SizedBox(height: 6),
            ...store.mySkills.map(
                  (s) => Card(
                color: AppColors.card,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  title: Text(
                    s.title,
                    style: TextStyle(
                      color: AppColors.text,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    s.category,
                    style: TextStyle(color: AppColors.primary),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, color: AppColors.primary),
                        onPressed: () => _editSkillDialog(context, s),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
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
            SizedBox(height: 16),
            Text(
              'My Tasks',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
            SizedBox(height: 6),
            ...store.myTasks.map(
                  (t) => Card(
                color: AppColors.card,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  title: Text(
                    t.title,
                    style: TextStyle(
                      color: AppColors.text,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    '${t.category} • ${t.budget} ${t.currency}',
                    style: TextStyle(color: AppColors.primary),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, color: AppColors.primary),
                        onPressed: () => _editTaskDialog(context, t),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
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