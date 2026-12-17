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
      isSkill? Expanded(
        child: Form(key: sk, child: ListView(children: [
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
        ],)),
      ) : Expanded(
        child: Form(key: tk, child: ListView(children: [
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
      ),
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
