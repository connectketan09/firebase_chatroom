// import 'package:flutter/material.dart';
// import '../models/student.dart';
// import 'dashboard_screen.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();

//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController rollController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();

//   @override
//   void dispose() {
//     nameController.dispose();
//     rollController.dispose();
//     emailController.dispose();
//     super.dispose();
//   }

//   void login() {
//     if (_formKey.currentState!.validate()) {
//       Student student = Student(
//         name: nameController.text,
//         rollNo: rollController.text,
//         branch: "Computer Engineering",
//         semester: "Third Semester",
//         email: emailController.text,
//         phone: "9876543210",
//       );

//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => DashboardScreen(student: student)),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.indigo.shade50,
//       appBar: AppBar(title: const Text("Student Portal")),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Card(
//             elevation: 8,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//             child: Padding(
//               padding: const EdgeInsets.all(20),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   children: [
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(15),
//                       child: Image.asset("assets/image.png", height: 180, fit: BoxFit.cover),
//                     ),

//                     const SizedBox(height: 20),

//                     const Text(
//                       "Student Login",
//                       style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
//                     ),

//                     const SizedBox(height: 25),

//                     TextFormField(
//                       controller: nameController,
//                       decoration: const InputDecoration(
//                         labelText: "Student Name",
//                         prefixIcon: Icon(Icons.person),
//                         border: OutlineInputBorder(),
//                       ),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return "Enter Student Name";
//                         }
//                         return null;
//                       },
//                     ),

//                     const SizedBox(height: 20),

//                     TextFormField(
//                       controller: rollController,
//                       decoration: const InputDecoration(
//                         labelText: "Roll Number",
//                         prefixIcon: Icon(Icons.badge),
//                         border: OutlineInputBorder(),
//                       ),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return "Enter Roll Number";
//                         }
//                         return null;
//                       },
//                     ),

//                     const SizedBox(height: 20),

//                     TextFormField(
//                       controller: emailController,
//                       keyboardType: TextInputType.emailAddress,
//                       decoration: const InputDecoration(
//                         labelText: "Email",
//                         prefixIcon: Icon(Icons.email),
//                         border: OutlineInputBorder(),
//                       ),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return "Enter Email";
//                         }

//                         if (!value.contains("@")) {
//                           return "Enter Valid Email";
//                         }

//                         return null;
//                       },
//                     ),

//                     const SizedBox(height: 30),

//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton.icon(
//                         onPressed: login,
//                         icon: const Icon(Icons.login),
//                         label: const Text("LOGIN", style: TextStyle(fontSize: 18)),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
