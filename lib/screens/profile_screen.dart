// import 'package:flutter/material.dart';
// import '../models/student.dart';

// class ProfileScreen extends StatelessWidget {
//   final Student student;

//   const ProfileScreen({super.key, required this.student});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Profile")),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             const CircleAvatar(radius: 60, backgroundImage: AssetImage("assets/image.png")),

//             const SizedBox(height: 20),

//             ListTile(
//               leading: const Icon(Icons.person),
//               title: const Text("Name"),
//               subtitle: Text(student.name),
//             ),

//             ListTile(
//               leading: const Icon(Icons.badge),
//               title: const Text("Roll No"),
//               subtitle: Text(student.rollNo),
//             ),

//             ListTile(
//               leading: const Icon(Icons.school),
//               title: const Text("Branch"),
//               subtitle: Text(student.branch),
//             ),

//             ListTile(
//               leading: const Icon(Icons.book),
//               title: const Text("Semester"),
//               subtitle: Text(student.semester),
//             ),

//             ListTile(
//               leading: const Icon(Icons.email),
//               title: const Text("Email"),
//               subtitle: Text(student.email),
//             ),

//             ListTile(
//               leading: const Icon(Icons.phone),
//               title: const Text("Phone"),
//               subtitle: Text(student.phone),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
