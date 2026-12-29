import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:student_managemnt/service/auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
},);

final authStateProvider = StreamProvider<User?>((ref) {
  final service =ref.watch(authServiceProvider);
  return service.authStateChanges;
},);