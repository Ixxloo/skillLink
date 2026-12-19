import 'package:flutter/material.dart';
import 'package:flutterproject/models/users.dart';
import 'package:flutterproject/store/app_store.dart';
import 'package:flutterproject/screens/auth_screen.dart';
import 'package:flutterproject/theme/app_colors.dart';
import 'package:flutterproject/data/currencies_data.dart';

class post_screen extends StatefulWidget {
  final VoidCallback onPosted;
  final AppStore store;

  const post_screen({super.key, required this.onPosted, required this.store});

  @override
  State<post_screen> createState() => _post_screenState();
}

class _post_screenState extends State<post_screen> {
  TextEditingController _skillTitle = TextEditingController();
  TextEditingController _skillCategory = TextEditingController();
  TextEditingController _skillDescription = TextEditingController();
  TextEditingController _budget = TextEditingController();
  TextEditingController _taskTitle = TextEditingController();
  TextEditingController _taskCategory = TextEditingController();
  TextEditingController _taskDescription = TextEditingController();
  DateTime? _deadline;

  final sk = GlobalKey<FormState>();
  final tk = GlobalKey<FormState>();

  String selectedCurrency = "JOD";

  void dispose() {
    _skillTitle.dispose();
    _skillCategory.dispose();
    _skillDescription.dispose();
    _taskTitle.dispose();
    _taskCategory.dispose();
    _taskDescription.dispose();
    _budget.dispose();
    super.dispose();
  }

  bool isSkill = false;

  void initState() {
    super.initState();
    isSkill = widget.store.currentUser?.role == Role.performer;
  }

  void openAuth() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AuthScreen(
          store: widget.store,
          onSuccess: () {
            setState(() {
              isSkill = widget.store.currentUser?.role == Role.performer;
              Navigator.pop(context);
            });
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
      fillColor: AppColors.card,
      border: _buildBorder(),
      enabledBorder: _buildBorder(),
      focusedBorder: _buildBorder(color: AppColors.primary, width: 1.8),
      errorBorder: _buildBorder(color: Colors.red, width: 1.4),
      focusedErrorBorder: _buildBorder(color: Colors.red, width: 1.8),
    );
  }

  String? titleValidator(String? s) {
    if (s != null && s.trim().isNotEmpty) return null;
    return "Please enter a title";
  }

  String? categoryValidator(String? s) {
    if (s != null && s.trim().isNotEmpty) return null;
    return "Please enter a category";
  }

  String? descriptionValidator(String? s) {
    if (s != null && s.trim().isNotEmpty) return null;
    return "Please enter a description";
  }

  String? titleValidator2(String? s) {
    //for tasks
    if (s != null && s.trim().isNotEmpty) return null;
    return "Please enter a title";
  }

  String? categoryValidator2(String? s) {
    if (s != null && s.trim().isNotEmpty) return null;
    return "Please enter a category";
  }

  String? descriptionValidator2(String? s) {
    if (s != null && s.trim().isNotEmpty) return null;
    return "Please enter a description";
  }

  String? budgetValidator(String? s) {
    if (s != null && !s.isEmpty && double.tryParse(s) != null)
      if (double.parse(s) > 0) return null;
    return "Please enter a valid amount to be paid for the task";
  }

  Future<void> selectDeadline() async {
    DateTime? selectDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(Duration(days: 1)),
      firstDate: DateTime.now().add(Duration(days: 1)),
      lastDate: DateTime(2030),
    );
    if (selectDate != null) {
      setState(() {
        _deadline = selectDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.store.isLoggedIn) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: Text("Post"),
          backgroundColor: AppColors.header,
          foregroundColor: AppColors.onHeader,
        ),
        body: Padding(
          padding: const EdgeInsets.all(14.0),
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
                    Icons.post_add,
                    size: 36,
                    color: AppColors.primary,
                  ),
                  title: Text(
                    "You are logged out",
                    style: TextStyle(
                      color: AppColors.text,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    "You must be logged in to post.",
                    style: TextStyle(color: AppColors.text),
                  ),
                ),
              ),
              SizedBox(height: 14),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    openAuth();
                  });
                },
                child: Text("Log in / Sign up"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text("Post"),
        backgroundColor: AppColors.header,
        foregroundColor: AppColors.onHeader,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        isSkill = false;
                      });
                    },
                    child: Text("Task Form"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: !isSkill
                          ? AppColors.primary
                          : AppColors.secondary,
                      foregroundColor: !isSkill ? Colors.white : AppColors.text,
                      padding: EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        isSkill = true;
                      });
                    },
                    child: Text("Skill Form"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isSkill
                          ? AppColors.primary
                          : AppColors.secondary,
                      foregroundColor: isSkill ? Colors.white : AppColors.text,
                      padding: EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              isSkill ? "Skill Form" : "Task Form",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
            SizedBox(height: 12),
            isSkill
                ? Expanded(
              child: Form(
                key: sk,
                child: ListView(
                  children: [
                    TextFormField(
                      controller: _skillTitle,
                      validator: titleValidator,
                      style: TextStyle(color: AppColors.text),
                      decoration: _buildDecoration(
                        label: "Title",
                        hint: "Enter skill title",
                      ),
                    ),
                    SizedBox(height: 12),
                    TextFormField(
                      controller: _skillCategory,
                      validator: categoryValidator,
                      style: TextStyle(color: AppColors.text),
                      decoration: _buildDecoration(
                        label: "Category",
                        hint: "Enter category",
                      ),
                    ),
                    SizedBox(height: 12),
                    TextFormField(
                      controller: _skillDescription,
                      validator: descriptionValidator,
                      style: TextStyle(color: AppColors.text),
                      decoration: _buildDecoration(
                        label: "Description",
                        hint: "Short description of your skill",
                      ),
                      maxLines: 4,
                    ),
                    SizedBox(height: 15),
                  ],
                ),
              ),
            )
                : Expanded(
              child: Form(
                key: tk,
                child: ListView(
                  children: [
                    TextFormField(
                      controller: _taskTitle,
                      validator: titleValidator2,
                      style: TextStyle(color: AppColors.text),
                      decoration: _buildDecoration(
                        label: "Title",
                        hint: "Enter task title",
                      ),
                    ),
                    SizedBox(height: 12),
                    TextFormField(
                      controller: _taskCategory,
                      validator: categoryValidator2,
                      style: TextStyle(color: AppColors.text),
                      decoration: _buildDecoration(
                        label: "Category",
                        hint: "Enter category",
                      ),
                    ),
                    SizedBox(height: 12),
                    TextFormField(
                      controller: _taskDescription,
                      validator: descriptionValidator2,
                      style: TextStyle(color: AppColors.text),
                      decoration: _buildDecoration(
                        label: "Description",
                        hint: "Short description of the task",
                      ),
                      maxLines: 4,
                    ),
                    SizedBox(height: 12),
                    TextFormField(
                      controller: _budget,
                      validator: budgetValidator,
                      keyboardType: TextInputType.number,
                      style: TextStyle(color: AppColors.text),
                      decoration: _buildDecoration(
                        label: "Budget",
                        hint: "Enter task budget",
                      ),
                    ),
                    SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      items: currencies,
                      initialValue: selectedCurrency,
                      dropdownColor: AppColors.card,
                      style: TextStyle(color: AppColors.text),
                      onChanged: (s) {
                        setState(() {
                          selectedCurrency = s!;
                        });
                      },
                      decoration: _buildDecoration(
                        label: "Currency",
                        hint: "Select currency",
                      ),
                    ),
                    SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: () {
                        selectDeadline();
                      },
                      icon: Icon(Icons.calendar_today_outlined),
                      label: Text(
                        _deadline == null
                            ? "Please select a deadline date"
                            : "${_deadline!.day}/${_deadline!.month}/${_deadline!.year}",
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondary,
                        foregroundColor: AppColors.text,
                        padding: EdgeInsets.symmetric(vertical: 14),
                        side: BorderSide(color: AppColors.primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                if (isSkill
                    ? sk.currentState!.validate()
                    : tk.currentState!.validate()) {
                  if (isSkill) {
                    widget.store.addSkill(
                      title: _skillTitle.text,
                      description: _skillDescription.text,
                      category: _skillCategory.text,
                    );
                    _skillTitle.clear();
                    _skillCategory.clear();
                    _skillDescription.clear();
                    sk.currentState!.reset();
                    widget.onPosted();
                  } else if (!isSkill && _deadline == null)
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Deadline required!")),
                    );
                  else {
                    widget.store.addTask(
                      title: _taskTitle.text,
                      description: _taskDescription.text,
                      category: _taskCategory.text,
                      budget: double.parse(_budget.text),
                      currency: selectedCurrency,
                      deadline: _deadline!,
                    );
                    _taskTitle.clear();
                    _taskDescription.clear();
                    _taskCategory.clear();
                    _budget.clear();
                    tk.currentState!.reset();
                    setState(() {
                      selectedCurrency = "JOD";
                      _deadline = null;
                    });
                    widget.onPosted();
                  }
                }
              },
              child: Text("Post"),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}