import 'package:flutter/material.dart';
import 'package:flutterproject/models/users.dart';
import 'package:flutterproject/store/app_store.dart';
import 'package:flutterproject/screens/auth_screen.dart';
import 'package:flutterproject/theme/app_colors.dart';

class post_screen extends StatefulWidget {
  final VoidCallback onPosted;
  final AppStore store;
  const post_screen({super.key, required this.onPosted, required this.store});

  @override
  State<post_screen> createState() => _post_screenState();
}

class _post_screenState extends State<post_screen> {

  TextEditingController _skillTitle=TextEditingController();
  TextEditingController _skillCategory=TextEditingController();
  TextEditingController _skillDescription=TextEditingController();
  TextEditingController _image=TextEditingController();
  TextEditingController _budget=TextEditingController();
  TextEditingController _taskTitle=TextEditingController();
  TextEditingController _taskCategory=TextEditingController();
  TextEditingController _taskDescription=TextEditingController();
  DateTime? _deadline;

  final sk=GlobalKey<FormState>();
  final tk=GlobalKey<FormState>();

  void dispose(){
    _skillTitle.dispose();
    _skillCategory.dispose();
    _skillDescription.dispose();
    _image.dispose();
    _taskTitle.dispose();
    _taskCategory.dispose();
    _taskDescription.dispose();
    _budget.dispose();
    super.dispose();
  }

  bool isSkill=false;
  void initState(){
    super.initState();
    isSkill=widget.store.currentUser?.role==Role.performer;
  }

  void openAuth(){
    Navigator.push(context, MaterialPageRoute(builder: (context)=>AuthScreen(store: widget.store, onSuccess: (){
      setState(() {
        isSkill=widget.store.currentUser?.role==Role.performer;
        Navigator.pop(context);
      });
    })));
  }

  String? imageValidator(String? s){
    if(s==null || s.isEmpty || s.startsWith("http"))
      return null;
    return "Invalid image URL";
  }
  String? titleValidator(String? s){
    if(s!=null && s.trim().isNotEmpty)
      return null;
    return "Please enter a title";
  }
  String? categoryValidator(String? s){
    if(s!=null && s.trim().isNotEmpty)
      return null;
    return "Please enter a category";
  }
  String? descriptionValidator(String? s){
    if(s!=null && s.trim().isNotEmpty)
      return null;
    return "Please enter a description";
  }
  String? titleValidator2(String? s){ //for tasks
    if(s!=null && s.trim().isNotEmpty)
      return null;
    return "Please enter a title";
  }
  String? categoryValidator2(String? s){
    if(s!=null && s.trim().isNotEmpty)
      return null;
    return "Please enter a category";
  }
  String? descriptionValidator2(String? s){
    if(s!=null && s.trim().isNotEmpty)
      return null;
    return "Please enter a description";
  }
  String? budgetValidator(String? s){
    if(s!=null && !s.isEmpty && double.tryParse(s)!=null)
      if(double.parse(s)>0)
        return null;
    return "Please enter a valid amount to be paid for the task";
  }

  Future<void> selectDeadline() async{
    DateTime? selectDate=await showDatePicker(context: context,
        initialDate: DateTime.now().add(Duration(days: 1)),
        firstDate: DateTime.now().add(Duration(days: 1)),
        lastDate: DateTime(2030));
    if(selectDate!=null){
      setState(() {
        _deadline=selectDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if(!widget.store.isLoggedIn){
      return Scaffold(body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text("You must be logged in in order to post"),
        SizedBox(height: 20,),
        ElevatedButton(onPressed: (){
          setState(() {
            openAuth();
          });
        }, child: Text("Log in"))
      ],),);
    }
    return Scaffold(body: Column(children: [
      ElevatedButton(onPressed: (){
        setState(() {
          isSkill=!isSkill;
        });
      }, child: Text(isSkill? "switch to task" : "switch to skill")),
      SizedBox(height: 20,),
      Text(isSkill? "Skill Form" : "Task Form"),
      SizedBox(height: 10,),
      isSkill? Form(key: sk, child: ListView(children: [
        SizedBox(child: TextFormField(controller: _skillTitle, validator: titleValidator,
          decoration: InputDecoration(hintText: "title: "),),
        width: 500, height: 100,),
        SizedBox(child: TextFormField(controller: _skillCategory, validator: categoryValidator,
          decoration: InputDecoration(hintText: "category: "),),
          width: 500, height: 100,),
        SizedBox(child: TextFormField(controller: _skillDescription, validator: descriptionValidator,
          decoration: InputDecoration(hintText: "description: "), maxLines: 4,),
          width: 500, height: 100,),
        SizedBox(child: TextFormField(controller: _image, validator: imageValidator,
          decoration: InputDecoration(hintText: "image URL (optional): "),),
          width: 500, height: 100,),
      ],)) : Form(key: tk, child: ListView(children: [
        SizedBox(child: TextFormField(controller: _taskTitle, validator: titleValidator2,
          decoration: InputDecoration(hintText: "title: "),),
          width: 500, height: 100,),
        SizedBox(child: TextFormField(controller: _taskCategory, validator: categoryValidator2,
          decoration: InputDecoration(hintText: "category: "),),
          width: 500, height: 100,),
        SizedBox(child: TextFormField(controller: _taskDescription, validator: descriptionValidator2,
          decoration: InputDecoration(hintText: "description: "), maxLines: 4,),
          width: 500, height: 100,),
        SizedBox(child: TextFormField(controller: _budget, validator: budgetValidator,
          decoration: InputDecoration(hintText: "task budget: "),),
          width: 500, height: 100,),
        ElevatedButton(onPressed: (){
            selectDeadline();
        }, child: Text(_deadline==null? "Please select a deadline date" : "${_deadline!.day}/${_deadline!.month}/${_deadline!.year}"))
      ],)),
      ElevatedButton(onPressed: (){
        setState(() {
          if(isSkill? sk.currentState!.validate() : tk.currentState!.validate()){
            if(isSkill){
              widget.store.addSkill(title: _skillTitle.text, description: _skillDescription.text, category: _skillCategory.text, imageUrl: _image.text);
              _skillTitle.clear();
              _skillCategory.clear();
              _skillDescription.clear();
              _image.clear();
              sk.currentState!.reset();
              widget.onPosted();
            }
            else if(!isSkill && _deadline==null)
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Deadline required!")));
            else{
              widget.store.addTask(title: _taskTitle.text, description: _taskDescription.text, category: _taskCategory.text, budget: double.parse(_budget.text), deadline: _deadline!);
              _taskTitle.clear();
              _taskDescription.clear();
              _taskCategory.clear();
              _budget.clear();
              _deadline=null;
              tk.currentState!.reset();
              widget.onPosted();
            }
          }
        });
      }, child: Text("Post"))
    ],),);
  }
}


/*class PostScreen extends StatefulWidget {
  final AppStore store;
  final VoidCallback onPosted;

  const PostScreen({
    super.key,
    required this.store,
    required this.onPosted,
  });

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _categoryController = TextEditingController();
  final _descController = TextEditingController();
  final _budgetController = TextEditingController();

  String _postType = 'skill'; // 'skill' أو 'task'

  @override
  void dispose() {
    _titleController.dispose();
    _categoryController.dispose();
    _descController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  void _openAuth() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (authContext) => AuthScreen(
          store: widget.store,
          onSuccess: () {
            setState(() {});
            Navigator.pop(authContext);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.store.currentUser == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Create Post'),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Card(
                child: ListTile(
                  leading: Icon(Icons.lock_outline, size: 36),
                  title: Text('Login required'),
                  subtitle: Text(
                    'Please login or sign up first to publish a skill or task.',
                  ),
                ),
              ),
              const SizedBox(height: 14),
              ElevatedButton(
                onPressed: _openAuth,
                child: const Text('Login / Sign Up'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Post'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Row(
                children: [
                  const Text('Type: '),
                  Radio<String>(
                    value: 'skill',
                    groupValue: _postType,
                    onChanged: (val) => setState(() => _postType = val!),
                  ),
                  const Text('Skill'),
                  Radio<String>(
                    value: 'task',
                    groupValue: _postType,
                    onChanged: (val) => setState(() => _postType = val!),
                  ),
                  const Text('Task'),
                ],
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  hintText: 'Enter title',
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                (val == null || val.trim().isEmpty) ? 'Enter title' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  hintText: 'Enter category',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => (val == null || val.trim().isEmpty)
                    ? 'Enter category'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Enter description',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => (val == null || val.trim().isEmpty)
                    ? 'Enter description'
                    : null,
              ),
              if (_postType == 'task') ...[
                const SizedBox(height: 12),
                TextFormField(
                  controller: _budgetController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Budget (\$)',
                    hintText: 'Enter budget',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;

                  if (_postType == 'skill') {
                    widget.store.addSkill(
                      title: _titleController.text,
                      description: _descController.text,
                      category: _categoryController.text,
                    );
                  } else {
                    final budget = double.tryParse(_budgetController.text) ?? 20;
                    widget.store.addTask(
                      title: _titleController.text,
                      description: _descController.text,
                      category: _categoryController.text,
                      budget: budget,
                      deadline: DateTime.now().add(const Duration(days: 7)),
                    );
                  }

                  _titleController.clear();
                  _categoryController.clear();
                  _descController.clear();
                  _budgetController.clear();
                  widget.onPosted();
                },
                child: const Text('Publish'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}*/