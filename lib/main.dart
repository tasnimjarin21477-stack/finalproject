import 'package:flutter/material.dart';
import 'package:flutter_application_2/login_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'auth_gate.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
 await Supabase.initialize(
  url: 'https://krgkwtoszubyccstbymq.supabase.co',
  anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImtyZ2t3dG9zenVieWNjc3RieW1xIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzg5NjQyMDcsImV4cCI6MjA5NDU0MDIwN30.hmUW0Xax9hW1pYqVuXdDANjopeoeKV0GhfJ8vu9pkYM',
 );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:  false,
      theme: ThemeData.dark() ,
     //home: HomePage(),
     //home: LoginPage(),
    home:AuthGate(),
    );
  }
}
      
      
