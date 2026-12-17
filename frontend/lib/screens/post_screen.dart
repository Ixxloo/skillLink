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
  TextEditingController _currency=TextEditingController();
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
    _currency.dispose();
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
  String? currencyValidator(String? s){
    if(s!=null && s.trim().isNotEmpty)
      return null;
    return "Please enter a valid currency for the budget";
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
      return Scaffold(backgroundColor: AppColors.background, body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text("You must be logged in in order to post", style: TextStyle(
              fontSize: 20, color: AppColors.text
            ),),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              setState(() {
                openAuth();
              });
            }, child: Text("Log in"), style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary, foregroundColor: Colors.white),)
          ],),
        ),
      ),);
    }
    return Scaffold(backgroundColor: AppColors.background, body: Padding(
      padding: const EdgeInsets.all(15.0),
      child: Center(
        child: Column(children: [
          ElevatedButton(onPressed: (){
            setState(() {
              isSkill=!isSkill;
            });
          }, child: Text(isSkill? "Switch to Task" : "Switch to Skill"), style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary, foregroundColor: Colors.white, 
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
          ),),
          SizedBox(height: 60,),
          Text(isSkill? "Skill Form" : "Task Form", style: TextStyle(
            fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.text
          ),),
          SizedBox(height: 10,),
          isSkill? Expanded(
            child: Form(key: sk, child: ListView(children: [
              Align(alignment: Alignment.topCenter,
                child: SizedBox(width: 500, child: TextFormField(controller: _skillTitle, validator: titleValidator,
                decoration: InputDecoration(hintText: "title: ", border: OutlineInputBorder(borderSide: BorderSide(color: AppColors.accent)),
                    filled: true, fillColor: AppColors.secondary, hintStyle: TextStyle(color: AppColors.accent)),),
              ),),
              SizedBox(height: 15),
                Align(alignment: Alignment.topCenter,
                  child: SizedBox(width: 500, child: TextFormField(controller: _skillCategory, validator: categoryValidator,
                decoration: InputDecoration(hintText: "category: ", border: OutlineInputBorder(borderSide: BorderSide(color: AppColors.accent)),
                filled: true, fillColor: AppColors.secondary, hintStyle: TextStyle(color: AppColors.accent)),),
                ),),
              SizedBox(height: 15),
                Align(alignment: Alignment.topCenter,
                  child: SizedBox(width: 500, child: TextFormField(controller: _skillDescription, validator: descriptionValidator,
                decoration: InputDecoration(hintText: "description: ",
                    border: OutlineInputBorder(borderSide: BorderSide(color: AppColors.accent)),
                filled: true, fillColor: AppColors.secondary, hintStyle: TextStyle(color: AppColors.accent)), maxLines: 4,),
                ),),
              SizedBox(height: 15),
                Align(alignment: Alignment.topCenter,
                  child: SizedBox(width: 500, child: TextFormField(controller: _image, validator: imageValidator,
                decoration: InputDecoration(hintText: "image URL (optional): "),),
                ),),
              SizedBox(height: 15),
            ],)),
          ) : Expanded(
            child: Form(key: tk, child: ListView(children: [
              Align(alignment: Alignment.topCenter,
              child: SizedBox(width: 500, child: TextFormField(controller: _taskTitle, validator: titleValidator2,
                decoration: InputDecoration(hintText: "title: ",
                    border: OutlineInputBorder(borderSide: BorderSide(color: AppColors.accent)),
                filled: true, fillColor: AppColors.secondary, hintStyle: TextStyle(color: AppColors.accent)),),
                ),),
              SizedBox(height: 15),
                Align(alignment: Alignment.topCenter,
                  child: SizedBox(width: 500, child: TextFormField(controller: _taskCategory, validator: categoryValidator2,
                decoration: InputDecoration(hintText: "category: ",
                    border: OutlineInputBorder(borderSide: BorderSide(color: AppColors.accent)),
                filled: true, fillColor: AppColors.secondary, hintStyle: TextStyle(color: AppColors.accent)),),
                ),),
              SizedBox(height: 15),
                Align(alignment: Alignment.topCenter,
                  child: SizedBox(width: 500, child: TextFormField(controller: _taskDescription, validator: descriptionValidator2,
                decoration: InputDecoration(hintText: "description: ", border: OutlineInputBorder(borderSide: BorderSide(color: AppColors.accent)),
                filled: true, fillColor: AppColors.secondary, hintStyle: TextStyle(color: AppColors.accent)), maxLines: 4,),
                ),),
              SizedBox(height: 15),
                Align(alignment: Alignment.topCenter,
                  child: SizedBox(width: 500, child: TextFormField(controller: _budget, validator: budgetValidator,
                decoration: InputDecoration(hintText: "task budget: ",
                    border: OutlineInputBorder(borderSide: BorderSide(color: AppColors.accent)),
                filled: true, fillColor: AppColors.secondary, hintStyle: TextStyle(color: AppColors.accent)),),
                ),),
              SizedBox(height: 15),
                Align(alignment: Alignment.topCenter,
                  child: SizedBox(width: 500, child: TextFormField(controller: _currency, validator: currencyValidator,
                decoration: InputDecoration(hintText: "currency (eg: USD, EUR, JOD): ",
                  border: OutlineInputBorder(borderSide: BorderSide(color: AppColors.accent)),
                filled: true, fillColor: AppColors.secondary, hintStyle: TextStyle(color: AppColors.accent)),),
                ),),
              SizedBox(height: 15),
                Align(alignment: Alignment.topCenter,
                  child: SizedBox(width: 500,
                child: ElevatedButton(onPressed: (){
                    selectDeadline();
                }, child: Text(_deadline==null? "Please select a deadline date" : "${_deadline!.day}/${_deadline!.month}/${_deadline!.year}"),
                  style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondary, foregroundColor: AppColors.text,
                    side: BorderSide(color: AppColors.primary)
                ),),
              ),),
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
                  widget.store.addTask(title: _taskTitle.text, description: _taskDescription.text, category: _taskCategory.text, budget: double.parse(_budget.text), currency: _currency.text, deadline: _deadline!);
                  _taskTitle.clear();
                  _taskDescription.clear();
                  _taskCategory.clear();
                  _budget.clear();
                  _currency.clear();
                  _deadline=null;
                  tk.currentState!.reset();
                  widget.onPosted();
                }
              }
            });
          }, child: Text("Post"), style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary, foregroundColor: Colors.white),)
        ],),
      ),
    ),);
  }
}
