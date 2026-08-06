// import 'package:flutter/material.dart';

// import '../models/student.dart';
// import '../screens/login_screen.dart';
// import '../screens/profile_screen.dart';
// import '../screens/settings_screen.dart';

// class AppDrawer extends StatelessWidget {
//   final Student student;

//   const AppDrawer({Key? key, required this.student}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         children: [
//           UserAccountsDrawerHeader(
//             decoration: const BoxDecoration(color: Colors.indigo),
//             accountName: Text(student.name),
//             accountEmail: Text(student.email),
//             currentAccountPicture: const CircleAvatar(
//               backgroundImage: AssetImage("assets/image.png"),
//             ),
//           ),

//           ListTile(
//             leading: const Icon(Icons.dashboard),
//             title: const Text("Dashboard"),
//             onTap: () {
//               Navigator.pop(context);
//             },
//           ),

//           ListTile(
//             leading: const Icon(Icons.person),
//             title: const Text("Profile"),
//             onTap: () {
//               Navigator.pop(context);

//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => ProfileScreen(student: student)),
//               );
//             },
//           ),

//           ListTile(
//             leading: const Icon(Icons.settings),
//             title: const Text("Settings"),
//             onTap: () {
//               Navigator.pop(context);

//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => SettingsScreen(student: student)),
//               );
//             },
//           ),

//           const Divider(),

//           ListTile(
//             leading: const Icon(Icons.logout, color: Colors.red),
//             title: const Text("Logout", style: TextStyle(color: Colors.red)),
//             onTap: () {
//               Navigator.pushAndRemoveUntil(
//                 context,
//                 MaterialPageRoute(builder: (context) => const LoginScreen()),
//                 (route) => false,
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
