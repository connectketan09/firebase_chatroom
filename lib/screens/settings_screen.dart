// import 'package:flutter/material.dart';
// import '../models/student.dart';
// import 'login_screen.dart';

// class SettingsScreen extends StatelessWidget {
//   final Student student;

//   const SettingsScreen({super.key, required this.student});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Settings")),
//       body: ListView(
//         children: [
//           ListTile(
//             leading: const Icon(Icons.person),
//             title: Text(student.name),
//             subtitle: Text(student.email),
//           ),

//           const Divider(),

//           const ListTile(
//             leading: Icon(Icons.info),
//             title: Text("Version"),
//             subtitle: Text("1.0.0"),
//           ),

//           const Divider(),

//           ListTile(
//             leading: const Icon(Icons.logout, color: Colors.red),
//             title: const Text("Logout"),
//             onTap: () {
//               Navigator.pushAndRemoveUntil(
//                 context,
//                 MaterialPageRoute(builder: (_) => const LoginScreen()),
//                 (route) => false,
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
