



import 'package:ai_202408b1_ecommerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController cPassController = TextEditingController();
  final GlobalKey<FormState> _key= GlobalKey<FormState>();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    nameController.dispose();
    emailController.dispose();
    passController.dispose();
    cPassController.dispose();
  }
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
                Text("Create Account Here !",style: TextStyle(fontSize: 30,letterSpacing: 4,decoration: TextDecoration.underline,fontStyle: FontStyle.italic),),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    validator: (value){
                      if(value!.isEmpty){
                        return "Name Can't Be Empty";
                      }
                      return null;
                    },
                    controller: nameController,
                    decoration: InputDecoration(
                        prefixIcon: Icon(Icons.person),
                        hintText: "Full Name",
                        border: OutlineInputBorder(),
                        focusedBorder: OutlineInputBorder()
                    ),
                  ),
                ),Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    validator: (value){
                      if(value!.isEmpty){
                        return "Email Can't Be Empty";
                      }

                      return null;
                    },
                    controller: emailController,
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
                        return "Password Can't Be Empty";
                      }

                      return null;
                    },
                    controller: passController,
                    decoration: InputDecoration(
                        prefixIcon: Icon(Icons.password),
                        suffixIcon: Icon(Icons.visibility),
                        hintText: "Password",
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
                        return "Password Can't Be Empty";
                      }
                      return null;
                    },
                    controller: cPassController,
                    decoration: InputDecoration(
                        prefixIcon: Icon(Icons.password),
                        suffixIcon: Icon(Icons.visibility),
                        hintText: "Confirm Password",
                        border: OutlineInputBorder(),
                        focusedBorder: OutlineInputBorder()
                    ),
                  ),
                ),

                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        minimumSize: Size(200, 50)
                    ),
                    onPressed: (){
                      if(_key.currentState!.validate()){}

                    }, child: Text("Signup")),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text("Already Have An Account? "),
                    TextButton(onPressed: (){
                      Navigator.pop(context);
                    }, child: Text("Login"))
                  ],
                )
              ],
            ),
          ),
        )
    );
  }
}
