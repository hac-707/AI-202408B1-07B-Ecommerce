



import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthController extends ChangeNotifier{

  final FirebaseAuth _auth= FirebaseAuth.instance;



  //signup

  Future<void> signupUser(String name,String email,String password)async{
   try{
     await _auth.createUserWithEmailAndPassword(email: email, password: password);
   }catch(e){}
  }


  //login

  //logout

  //forgetPassword

}



