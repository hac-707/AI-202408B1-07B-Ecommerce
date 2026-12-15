



import 'package:ai_202408b1_ecommerce/screens/authentication/signup_screen.dart';
import 'package:ai_202408b1_ecommerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final GlobalKey<FormState> _key= GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
            AppColors.primary,
            AppColors.secondary,
            AppColors.primary,
          ])
        ),
        child: Form(
          key: _key,
          child: Column(
            spacing: 10,
            mainAxisAlignment: .center,
            children: [
              Text("Welcome",style: TextStyle(fontSize: 30,letterSpacing: 4,decoration: TextDecoration.underline,fontStyle: FontStyle.italic),),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  validator: (value){
                    if(value!.isEmpty){
                      return "Email Can't Be Empty";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email),
                    hintText: "Email",
                    border: OutlineInputBorder(),
                    focusedBorder: OutlineInputBorder()
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  obscureText: true,
                  validator: (value){
                    if(value!.isEmpty){
                      return "Pasword Can't Be Empty";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                      prefixIcon: Icon(Icons.password),
                      suffixIcon: Icon(Icons.visibility),
                      hintText: "Password",
                      border: OutlineInputBorder(),
                      focusedBorder: OutlineInputBorder()
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: .end,
                children: [
                  TextButton(onPressed: (){},child: Text("Forget Password?"),),
                ],
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(200, 50)
                  ),
                  onPressed: (){
                    if(_key.currentState!.validate()){}
                  }, child: Text("Login")),
              Row(
                mainAxisAlignment: .center,
                children: [
                  Text("Don't Have An Account? "),
                  TextButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context){
                      return SignupScreen();
                    }));
                  }, child: Text("Create Account"))
                ],
              )
            ],
          ),
        ),
      )
    );
  }
}
