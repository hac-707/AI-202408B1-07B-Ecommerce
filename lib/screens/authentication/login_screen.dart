



import 'package:ai_202408b1_ecommerce/controllers/auth_controller.dart';
import 'package:ai_202408b1_ecommerce/screens/authentication/signup_screen.dart';
import 'package:ai_202408b1_ecommerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isVisible= true;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final GlobalKey<FormState> _key= GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    AuthController authController = Provider.of<AuthController>(context);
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
                  controller: emailController,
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
                  controller: passController,
                  obscureText: isVisible,
                  validator: (value){
                    if(value!.isEmpty){
                      return "Pasword Can't Be Empty";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                      prefixIcon: Icon(Icons.password),
                      suffixIcon: IconButton(onPressed: (){
                        setState(() {
                          isVisible = !isVisible;
                        });
                      },icon: isVisible?Icon(Icons.visibility):Icon(Icons.visibility_off)),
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
                  onPressed: ()async{
                    if(_key.currentState!.validate()){
                    String result=  await authController.loginUser(emailController.text, passController.text, context);
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result)));

                    }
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
