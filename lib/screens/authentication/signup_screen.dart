



import 'package:ai_202408b1_ecommerce/controllers/auth_controller.dart';
import 'package:ai_202408b1_ecommerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';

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
  bool isVisible= true;
  bool isVisible2= true;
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
                    obscureText: isVisible,
                    validator: (value){
                      if(value!.isEmpty){
                        return "Password Can't Be Empty";
                      }

                      return null;
                    },
                    controller: passController,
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
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    obscureText: isVisible2,
                    validator: (value){
                      if(value!.isEmpty){
                        return "Password Can't Be Empty";
                      }
                      return null;
                    },
                    controller: cPassController,
                    decoration: InputDecoration(
                        prefixIcon: Icon(Icons.password),
                        suffixIcon: IconButton(onPressed: (){
                          setState(() {
                            isVisible2 = !isVisible2;
                          });
                        },icon: isVisible2?Icon(Icons.visibility):Icon(Icons.visibility_off)),
                        hintText: "Confirm Password",
                        border: OutlineInputBorder(),
                        focusedBorder: OutlineInputBorder()
                    ),
                  ),
                ),

                authController.isLoading?SpinKitThreeBounce(color: AppColors.textColor,): ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        minimumSize: Size(200, 50)
                    ),
                    onPressed: ()async{
                      if(_key.currentState!.validate()){
                        if(passController.text == cPassController.text){
                         String result=  await authController.signupUser(nameController.text, emailController.text.trim(), passController.text);
                         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result)));
                         nameController.clear();
                         emailController.clear();
                         passController.clear();
                         cPassController.clear();
                        }else{
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Password Not Matched")));
                        }
                      }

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
