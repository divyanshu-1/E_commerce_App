import 'package:e_commerce/screens/onboarding_screen.dart';
import 'package:e_commerce/utils/theme/theme.dart';
import 'package:e_commerce/providers/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: Mytheme.lightTheme,
        darkTheme: Mytheme.darkTheme,
        home: OnboardingScreen(), // Start with splash
      ),
    );
  }
}
