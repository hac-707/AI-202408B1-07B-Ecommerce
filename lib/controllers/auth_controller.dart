



import 'package:ai_202408b1_ecommerce/admin/admin_dashboard_screen.dart';
import 'package:ai_202408b1_ecommerce/screens/user_home_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthController extends ChangeNotifier{
 bool isLoading = false;
  final FirebaseAuth _auth= FirebaseAuth.instance;
 final FirebaseFirestore _firestore = FirebaseFirestore.instance;


  //signup

  Future<String> signupUser(String name,String email,String password)async{

   try{
     isLoading = true;
     notifyListeners();
    UserCredential userCredential=  await _auth.createUserWithEmailAndPassword(email: email, password: password);
    await _firestore.collection("users").doc(userCredential.user!.uid).set({
      "uid":userCredential.user!.uid,
      "name":name,
      "email":email.toLowerCase().trim(),
      "role":"user",
      "wishlist":[]
    });
     isLoading = false;
     notifyListeners();
    return "Account Created Successfully";
   }catch(e){
     isLoading = false;
     notifyListeners();
     return e.toString();
   }
  }


  //login
  Future<String> loginUser(String email,String password,BuildContext context)async{
    try{
      isLoading = true;
      notifyListeners();
    UserCredential userCredential =  await _auth.signInWithEmailAndPassword(email: email, password: password);
    DocumentSnapshot snapshot=  await _firestore.collection("users").doc(userCredential.user!.uid).get();
    if(snapshot["role"] =="admin"){
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context){
        return AdminDashboardScreen();
      }), (route) => false);

    }else{
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context){
        return UserHomeScreen();
      }), (route) => false);
    }
      isLoading = false;
      notifyListeners();
    return "Logged In Successfully";
    }catch(e){
      isLoading = false;
      notifyListeners();
      return e.toString();
    }
  }




  //logout

  //forgetPassword

}



