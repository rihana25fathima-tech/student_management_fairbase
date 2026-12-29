import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth auth = FirebaseAuth.instance;
  
  //register
  Future<UserCredential>register(String email,String password)async{
return await auth.createUserWithEmailAndPassword(email: email, password: password);
  }
  //login
  Future<UserCredential>login(String email,String password)async{
return await auth.signInWithEmailAndPassword(email: email, password: password);
  }

//logout
  Future<void>logout()async{
return await auth.signOut();
  }
  //curretnt user
  User? get currentuser => auth.currentUser;
  //auth stat changes
  Stream<User?>get authStateChanges => auth.authStateChanges();
}