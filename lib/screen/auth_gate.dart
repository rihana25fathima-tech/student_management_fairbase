import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:student_managemnt/provider/auth_provider.dart';
import 'package:student_managemnt/screen/home_screen.dart';
import 'package:student_managemnt/screen/login_screen.dart';

class Authgate extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final authstate = ref.watch(authStateProvider);
    return authstate.when(data: (user) {
    return  user !=null
      ? HomeScreen()
      : LoginScreen();
    }, error: (error, stackTrace) => Text(error.toString()),
     loading: () => Center(child: CircularProgressIndicator(),),);
  }
}