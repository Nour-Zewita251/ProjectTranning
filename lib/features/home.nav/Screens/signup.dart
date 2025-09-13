import 'package:flutter/material.dart';
import 'package:men_store_cis_training/features/home_nav/signup/view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SignUpScreen(),
    );
  }
}

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: const Color(0xfff5f5f5),
  body: Center(
   child: LayoutBuilder(
    builder: (context, constraints){
    return Container(
   width: constraints.maxWidth * 0.5,
  height: 800,
   color: const Color(0xfff5f5f5),
   child: Column(
     children: [
    const Text(
       " Create an account",
      style: TextStyle(
     fontSize: 22,
   fontWeight: FontWeight.bold,
    ),
   ),

  const SizedBox( height: 8),
   const Text(
     "Let's create your account.",
   style: TextStyle(
   fontSize: 15,
   color: Colors.grey,
     ),
   ),
    const SizedBox( height: 40),
    const Text(
     "Full Name",
  style: TextStyle(
  fontWeight: FontWeight.w500,
     ),
   ),

     const SizedBox( height: 10),
      TextField(
      decoration: InputDecoration(
      hintText: "Enter Your full name",
        border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      ),
     contentPadding: const EdgeInsets.symmetric(
       horizontal: 16,
        vertical: 14,
    ),
    ),
     ),
   const SizedBox(height: 24),
  const Text(
    "User Name",
  style: TextStyle(
    fontWeight: FontWeight.w500,
     ),
 ),

 const SizedBox(height: 10),
     TextField(
      decoration: InputDecoration(
      hintText: " Enter your email address",
       border: OutlineInputBorder(
       borderRadius: BorderRadius.circular(8),
 ),
 contentPadding: const EdgeInsets.symmetric(
  horizontal: 16,
  vertical: 14,
 ),
 ),
  ),

   const SizedBox( height: 40),
    const Text(
         "Password",
      style: TextStyle(
       fontWeight: FontWeight.w500,
    ),
    ),

     const SizedBox( height: 10),
      TextField(
       obscureText: true,
       decoration: InputDecoration(
         hintText: "Enter your password",
         border: OutlineInputBorder(
           borderRadius: BorderRadius.circular(8),
         ),
             contentPadding: const EdgeInsets.symmetric(
               horizontal: 16,
               vertical: 14,
 ),
   ),
      ),


   const SizedBox( height: 40),
     const Text(
       "Confirm Password",
     style: TextStyle(
       fontWeight: FontWeight.w500,
    ),
 ),

   const SizedBox( height: 10),
     TextField(
      obscureText: true,
      decoration: InputDecoration(
          hintText: "Enter your password",
           border: OutlineInputBorder(
             borderRadius: BorderRadius.circular(8),
    ),
         contentPadding: const EdgeInsets.symmetric(
           horizontal: 16,
             vertical: 14,
   ),
   ),
    ),

    const SizedBox(height: 10),
      SizedBox(
       width: double.infinity,
       height: 50,
       child: ElevatedButton(
         onPressed: (){},
          style: ElevatedButton.styleFrom(
           backgroundColor: Colors.blue,
     ),
         child: Text("create Account"),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}