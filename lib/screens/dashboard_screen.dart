// import 'package:flutter/material.dart';

// import '../models/student.dart';
// import '../widgets/app_drawer.dart';
// import '../widgets/dashboard_card.dart';
// import 'profile_screen.dart';
// import 'settings_screen.dart';

// class DashboardScreen extends StatefulWidget {
//   final Student student;

//   const DashboardScreen({super.key, required this.student});

//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   int _selectedIndex = 0;

//   void _onItemTapped(int index) {
//     if (index == 0) {
//       setState(() {
//         _selectedIndex = 0;
//       });
//     } else if (index == 1) {
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (_) => ProfileScreen(student: widget.student)),
//       );
//     } else if (index == 2) {
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (_) => SettingsScreen(student: widget.student)),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Dashboard"), centerTitle: true),

//       drawer: AppDrawer(student: widget.student),

//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             /// Student Profile Card
//             Card(
//               elevation: 6,
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//               child: Padding(
//                 padding: const EdgeInsets.all(15),
//                 child: Row(
//                   children: [
//                     const CircleAvatar(radius: 35, backgroundImage: AssetImage("assets/image.png")),

//                     const SizedBox(width: 15),

//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "Welcome ${widget.student.name}",
//                             style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                           ),

//                           const SizedBox(height: 5),

//                           Text("Roll No : ${widget.student.rollNo}"),
//                         ],
//                       ),
//                     ),

//                     const Icon(Icons.verified, color: Colors.green),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 20),

//             GridView.count(
//               crossAxisCount: 2,
//               crossAxisSpacing: 15,
//               mainAxisSpacing: 15,
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               children: [
//                 DashboardCard(title: "Branch", value: widget.student.branch, icon: Icons.school),

//                 DashboardCard(
//                   title: "Semester",
//                   value: widget.student.semester,
//                   icon: Icons.menu_book,
//                 ),

//                 DashboardCard(title: "Email", value: widget.student.email, icon: Icons.email),

//                 DashboardCard(title: "Phone", value: widget.student.phone, icon: Icons.phone),
//               ],
//             ),
//           ],
//         ),
//       ),

//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _selectedIndex,
//         selectedItemColor: Colors.indigo,
//         onTap: _onItemTapped,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: "Dashboard"),

//           BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),

//           BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
//         ],
//       ),
//     );
//   }
// }
