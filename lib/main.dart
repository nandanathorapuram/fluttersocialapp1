import 'package:flutter/material.dart';

import 'package:flutter_socialapp1/controller/session_services.dart';
import 'package:flutter_socialapp1/view/screens/feed_screen.dart';
import 'package:flutter_socialapp1/view/screens/login_screen.dart';
import 'package:flutter_socialapp1/view/screens/post_screen.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SessionService.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PostProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Social',
        theme: ThemeData(
          primarySwatch: Colors.purple,
          scaffoldBackgroundColor: Colors.grey[100],
          textTheme: GoogleFonts.poppinsTextTheme(),
        ),
        home: SessionService.isLoggedIn ? FeedScreen() : LoginScreen(),
      ),
    );
  }
}
