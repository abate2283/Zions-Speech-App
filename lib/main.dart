// lib/main.dart
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:zions_talking_app/services/database_service.dart';
import 'speak_screen.dart';
import 'models/category_model.dart';
import 'models/item_model.dart';



void main() async {
  await Hive.initFlutter();

  Hive.registerAdapter(ItemModelAdapter());
  Hive.registerAdapter(CategoryModelAdapter());

  await Hive.openBox<CategoryModel>('categories');

  // Seed database only if empty
  await DatabaseService.seedDatabaseIfEmpty(allCategories);
  runApp(const ZionsTalkingApp());
}

class ZionsTalkingApp extends StatelessWidget {
  const ZionsTalkingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CategoryScreen(),
    );
  }
}

/// ---------------------
/// DYNAMIC CATEGORY MAP
///final Map<String, Map<String, dynamic>> allCategories = {


final Map<String, Map<String, dynamic>> allCategories = {
  "Food": {
    'color': Colors.orange,
    'icon': 'assets/images/apple.png  ',
    'items': [
      {'label': 'Apple', 'image': 'assets/images/apple.png'},
      {'label': 'Water', 'image': 'assets/images/water.png'},
      {'label': 'Juice', 'image': 'assets/images/juice.png'},
      {'label': 'Snack', 'image': 'assets/images/snack.png'},
    ],
  },

"Home": {
  'color': Colors.brown,
  'icon': 'assets/images/home.png',
  'items': [
    {'label': 'Bed', 'image': 'assets/images/bed.png'},
    {'label': 'TV', 'image': 'assets/images/tv.png'},
    {'label': 'Kitchen', 'image': 'assets/images/kitchen.png'},
    {'label': 'Bath', 'image': 'assets/images/bath.png'},
  ],
},
"Outdoor": {
    'color': Colors.teal,
    'icon': 'assets/images/tree.png',
    'items': [
      {'label': 'Park', 'image': 'assets/images/park.png'},
      {'label': 'Playground', 'image': 'assets/images/playground.png'},
      {'label': 'Walk', 'image': 'assets/images/walk.png'},
      {'label': 'Bike', 'image': 'assets/images/bike.png'},
    ],
  },

    "Activities": {
    'color': Colors.redAccent,
    'icon': 'assets/images/play.png',
    'items': [
      {'label': 'Read', 'image': 'assets/images/read.png'},
      {'label': 'Draw', 'image': 'assets/images/draw.png'},
      {'label': 'Music', 'image': 'assets/images/music.png'},
      {'label': 'Game', 'image': 'assets/images/game.png'},
    ],
  },
  "Needs": {
    'color': Colors.green,
    'icon': 'assets/images/help.png',
    'items': [
      {'label': 'Help', 'image': 'assets/images/help.png'},
      {'label': 'Toilet', 'image': 'assets/images/toilet.png'},
      {'label': 'Potty', 'image': 'assets/images/potty.png'},
      {'label': 'Break', 'image': 'assets/images/break.png'},
      {'label': 'Stop', 'image': 'assets/images/stop.png'},

    ],
  },
    "Medical": {
    'color': Colors.red,
    'icon': 'assets/images/doctor.png',
    'items': [
      {'label': 'Doctor', 'image': 'assets/images/doctor.png'},
      {'label': 'Medicine', 'image': 'assets/images/medicine.png'},
      {'label': 'Hurt', 'image': 'assets/images/hurt.png'},
      {'label': 'Hospital', 'image': 'assets/images/hospital.png'},
    ],
  },
  "Emotions": {
    'color': Colors.pink,
    'icon': 'assets/images/happy.png',
    'items': [
      {'label': 'Happy', 'image': 'assets/images/happy.png'},
      {'label': 'Sad', 'image': 'assets/images/sad.png'},
      {'label': 'Mad', 'image': 'assets/images/mad.png'},
       {'label': 'Excited', 'image': 'assets/images/excited.png'},
    ],
  },
    "School": {
    'color': Colors.deepPurple,
    'icon': 'assets/images/school.png',
    'items': [
      {'label': 'Teacher', 'image': 'assets/images/teacher.png'},
      {'label': 'Class', 'image': 'assets/images/class.png'},
      {'label': 'Homework', 'image': 'assets/images/homework.png'},
      {'label': 'Bus', 'image': 'assets/images/bus.png'},
    ],
  },

  "Family": {
    'color': Colors.blue,
    'icon': 'assets/images/daddy.png',
    'items': [
      {'label': 'Daddy', 'image': 'assets/images/daddy.png'},
      {'label': 'Mommy', 'image': 'assets/images/mommy.png'},
      {'label': 'Angel', 'image': 'assets/images/sister.png'},
      {'label': 'Zion', 'image': 'assets/images/zion.png'},
    ],
  },
};

/// HOME SCREEN
/// ---------------------
class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Zion's Talking App"),
        backgroundColor: Colors.deepPurple,
      ),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<CategoryModel>('categories').listenable(),
        builder: (context, Box<CategoryModel> box, _) {

          final categories = box.values.toList();

          return GridView.builder(
            padding: const EdgeInsets.all(20),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {

              final category = categories[index];


              return CategoryButton(
                category: category,
                title: category.title,
                categoryData: category.data,
              );
            },
          );
        },
      ),


    );
  }
}

/// ---------------------
/// CATEGORY BUTTON
/// ---------------------
///

class CategoryButton extends StatefulWidget {
  final String title;
  final Map<String, dynamic> categoryData;
  final CategoryModel category; // store the category

  const CategoryButton({
    super.key,
    required this.title,
    required this.categoryData,
    required this.category,
  });

  @override
  State<CategoryButton> createState() => _CategoryButtonState();
}

class _CategoryButtonState extends State<CategoryButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // Animation for pop/bounce effect
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.0,
      upperBound: 0.1,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTap() async {
    await _controller.forward();
    await _controller.reverse();

    // Navigate to SpeakScreen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            SpeakScreen(categoryKey: widget.title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Use default color if the category color is null
    final buttonColor = widget.category.color ?? Colors.deepPurple;

    return GestureDetector(
      onTap: _onTap,
      child: ScaleTransition(
        scale: Tween<double>(begin: 1.0, end: 0.9).animate(_animation),
        child: Container(
          decoration: BoxDecoration(
            color: buttonColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              widget.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// class CategoryButton extends StatefulWidget {
//   final String title;
//   final Map<String, dynamic> categoryData;
//
//   const CategoryButton({
//     super.key,
//     required this.title,
//     required this.categoryData, required CategoryModel category,
//   });
//
//   @override
//   State<CategoryButton> createState() => _CategoryButtonState();
// }

//
// class _CategoryButtonState extends State<CategoryButton>
//     with SingleTickerProviderStateMixin {
//   late final AnimationController _controller;
//   late final Animation<double> _animation;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Animation for pop/bounce effect
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 100),
//       lowerBound: 0.0,
//       upperBound: 0.1,
//     );
//     _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   void _onTap() async {
//     await _controller.forward();
//     await _controller.reverse();
//
//     // Navigate to SpeakScreen
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) =>
//             SpeakScreen(categoryKey: widget.title), // existing SpeakScreen
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final color = widget.categoryData['color'] as Color;
//     final iconPath = widget.categoryData['icon'] as String;
//
//     return GestureDetector(
//       onTap: _onTap,
//       child: AnimatedBuilder(
//         animation: _animation,
//         builder: (context, child) {
//           final scale = 1 + _animation.value;
//           return Transform.scale(
//             scale: scale,
//             child: child,
//           );
//         },
//         child: Container(
//           decoration: BoxDecoration(
//             color: color,
//             shape: BoxShape.circle,
//             boxShadow: [
//               BoxShadow(
//                 color: color.withOpacity(0.6),
//                 spreadRadius: 2,
//                 blurRadius: 8,
//                 offset: const Offset(0, 4),
//               ),
//             ],
//           ),
//           child: Center(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // Icon or image
//                 ClipOval(
//                   child: Image.asset(
//                     iconPath,
//                     width: 60,
//                     height: 60,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   widget.title,
//                   style: const TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }





//
// void main() {
//   runApp(const ZionsTalkingApp());
// }
//
// /// ---------------------
// /// MAIN APP
// /// ---------------------
// class ZionsTalkingApp extends StatelessWidget {
//   const ZionsTalkingApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: CategoryScreen(),
//     );
//   }
// }
//
// /// ---------------------
// /// DYNAMIC CATEGORY MAP
// /// ---------------------
// /// Add new categories here; SpeakScreen handles them automatically
// final Map<String, List<Map<String, String>>> allCategories = {
//   "Food": [
//     {'label': 'Apple', 'image': 'assets/images/apple.png'},
//     {'label': 'Water', 'image': 'assets/images/water.png'},
//     {'label': 'Food', 'image': 'assets/images/food.png'},
//   ],
//   "Needs": [
//     {'label': 'Help', 'image': 'assets/images/help.png'},
//     {'label': 'Toilet', 'image': 'assets/images/toilet.png'},
//     {'label': 'Potty', 'image': 'assets/images/potty.png'},
//   ],
//   "Emotions": [
//     {'label': 'Happy', 'image': 'assets/images/happy.png'},
//     {'label': 'Sad', 'image': 'assets/images/sad.png'},
//   ],
//   "Family": [
//     {'label': 'Daddy', 'image': 'assets/images/daddy.png'},
//     {'label': 'Mommy', 'image': 'assets/images/mommy.png'},
//     {'label': 'Sister', 'image': 'assets/images/sister.png'},
//   ],
// };
//
// /// ---------------------
// /// HOME SCREEN
// /// ---------------------
// class CategoryScreen extends StatelessWidget {
//   const CategoryScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Zion's Talking App")),
//       body: GridView.count(
//         crossAxisCount: 2,
//         padding: const EdgeInsets.all(20),
//         crossAxisSpacing: 20,
//         mainAxisSpacing: 20,
//         children: allCategories.keys
//             .map(
//               (category) => CategoryButton(
//             title: category,
//             categoryKey: category,
//           ),
//         )
//             .toList(),
//       ),
//     );
//   }
// }
//
// /// ---------------------
// /// CATEGORY BUTTON
// /// ---------------------
// class CategoryButton extends StatelessWidget {
//   final String title;
//   final String categoryKey;
//
//   const CategoryButton({
//     super.key,
//     required this.title,
//     required this.categoryKey,
//   });
//
//   // Optional: map categories to colors
//   static const Map<String, Color> categoryColors = {
//     "Food": Colors.orange,
//     "Needs": Colors.green,
//     "Emotions": Colors.pink,
//     "Family": Colors.blue,
//   };
//
//   @override
//   Widget build(BuildContext context) {
//     final color = categoryColors[categoryKey] ?? Colors.grey;
//
//     return ElevatedButton(
//       style: ElevatedButton.styleFrom(
//         padding: const EdgeInsets.all(20),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(24),
//         ),
//         backgroundColor: color,
//         elevation: 8,
//       ),
//       onPressed: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => SpeakScreen(categoryKey: categoryKey),
//           ),
//         );
//       },
//       child: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 24,
//           fontWeight: FontWeight.bold,
//           color: Colors.white,
//         ),
//       ),
//     );
//   }
// }

//
// class CategoryButton extends StatelessWidget {
//   final String title;
//   final String categoryKey;
//
//   const CategoryButton({
//     super.key,
//     required this.title,
//     required this.categoryKey,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       style: ElevatedButton.styleFrom(
//         padding: const EdgeInsets.all(16),
//         textStyle: const TextStyle(fontSize: 22),
//       ),
//       onPressed: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => SpeakScreen(categoryKey: categoryKey),
//           ),
//         );
//       },
//       child: Text(title),
//     );
//   }
// }









































































//
//
// import 'package:flutter/material.dart';
// import 'package:flutter_tts/flutter_tts.dart';
// import 'speak_screen.dart';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_tts/flutter_tts.dart';
//
// void main() {
//   runApp(const ZionsTalkingApp());
// }
//
// class ZionsTalkingApp extends StatelessWidget {
//   const ZionsTalkingApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: CategoryScreen(),
//     );
//   }
// }
//
// /// ---------------------
// /// DYNAMIC CATEGORY MAP
// /// ---------------------
// /// Add new categories here, no need to touch SpeakScreen
// final Map<String, List<Map<String, String>>> allCategories = {
//   "Food": [
//     {'label': 'Apple', 'image': 'assets/images/apple.png'},
//     {'label': 'Water', 'image': 'assets/images/water.png'},
//   ],
//   "Needs": [
//     {'label': 'Help', 'image': 'assets/images/help.png'},
//     {'label': 'Toilet', 'image': 'assets/images/toilet.png'},
//     {'label': 'Toilet', 'image': 'assets/images/potty.png'},
//   ],
//   "Emotions": [
//     {'label': 'Happy', 'image': 'assets/images/happy.png'},
//     {'label': 'Sad', 'image': 'assets/images/sad.png'},
//   ],
//   "Family": [
//     {'label': 'Daddy', 'image': 'assets/images/daddy.png'},
//     {'label': 'Mommy', 'image': 'assets/images/mommy.png'},
//     {'label': 'Sister', 'image': 'assets/images/sister.png'},
//   ],
// };
//
// /// ---------------------
// /// HOME SCREEN
// /// ---------------------
// class CategoryScreen extends StatelessWidget {
//   const CategoryScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Zion's Talking App")),
//       body: GridView.count(
//         crossAxisCount: 2,
//         padding: const EdgeInsets.all(20),
//         crossAxisSpacing: 20,
//         mainAxisSpacing: 20,
//         children: allCategories.keys
//             .map(
//               (category) => CategoryButton(
//             title: category,
//             categoryKey: category,
//           ),
//         )
//             .toList(),
//       ),
//     );
//   }
// }
//
// /// ---------------------
// /// CATEGORY BUTTON
// /// ---------------------
//
// class CategoryButton extends StatelessWidget {
//   final String title;
//   final String categoryKey;
//
//   const CategoryButton({
//     super.key,
//     required this.title,
//     required this.categoryKey,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       style: ElevatedButton.styleFrom(
//         padding: const EdgeInsets.all(16),
//         textStyle: const TextStyle(fontSize: 22),
//       ),
//       onPressed: () {
//         // Navigate to the SpeakScreen page for this category
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => SpeakScreen(categoryKey: categoryKey),
//           ),
//         );
//       },
//       child: Text(title),
//     );
//   }
// }
// // class CategoryButton extends StatelessWidget {
// //   final String title;
// //   final String categoryKey;
// //
// //   const CategoryButton({
// //     super.key,
// //     required this.title,
// //     required this.categoryKey,
// //   });
// //
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return ElevatedButton(
// //       style: ElevatedButton.styleFrom(
// //         textStyle: const TextStyle(fontSize: 24),
// //       ),
// //       onPressed: () {
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(
// //             builder: (_) => SpeakScreen(categoryKey: categoryKey),
// //           ),
// //         );
// //       },
// //       child: Text(title),
// //     );
// //   }
// // }
//
// /// ---------------------
// /// SPEAK SCREEN
// /// ---------------------
//
//
// class SpeakScreen extends StatefulWidget {
//   final String categoryKey;
//
//   const SpeakScreen({super.key, required this.categoryKey});
//
//   @override
//   State<SpeakScreen> createState() => _SpeakScreenState();
// }
//
// class _SpeakScreenState extends State<SpeakScreen> {
//   final FlutterTts tts = FlutterTts();
//   late List<Map<String, String>> items;
//
//   @override
//   void initState() {
//     super.initState();
//     // Dynamically get items from the category map
//     items = allCategories[widget.categoryKey] ?? [];
//   }
//
//   Future<void> speak(String text) async {
//     await tts.setPitch(1.0);
//     await tts.setSpeechRate(0.5);
//     await tts.speak(text);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(widget.categoryKey)),
//       body: GridView.builder(
//         padding: const EdgeInsets.all(16),
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2,       // 2 images per row
//           crossAxisSpacing: 16,
//           mainAxisSpacing: 16,
//           childAspectRatio: 1,     // square cells
//         ),
//         itemCount: items.length,
//         itemBuilder: (context, index) {
//           final item = items[index];
//
//           return GestureDetector(
//             onTap: () => speak(item['label']!),
//             child: Card(
//               clipBehavior: Clip.hardEdge, // image won't overflow
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Stack(
//                 children: [
//                   // The image fills the entire cell
//                   Positioned.fill(
//                     child: Image.asset(
//                       item['image']!,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   // Label overlay at bottom
//                   Positioned(
//                     bottom: 0,
//                     left: 0,
//                     right: 0,
//                     child: Container(
//                       color: Colors.black54,
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 6, vertical: 4),
//                       child: Text(
//                         item['label']!,
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
// class SpeakScreen extends StatefulWidget {
//   final String categoryKey;
//
//   const SpeakScreen({super.key, required this.categoryKey});
//
//   @override
//   State<SpeakScreen> createState() => _SpeakScreenState();
// }



// class _SpeakScreenState extends State<SpeakScreen> {
//   final FlutterTts tts = FlutterTts();
//   late List<Map<String, String>> items;
//
//   @override
//   void initState() {
//     super.initState();
//     // Dynamically get items from the map
//     items = allCategories[widget.categoryKey] ?? [];
//   }
//
//   Future<void> speak(String text) async {
//     await tts.setPitch(1.0);
//     await tts.setSpeechRate(0.5);
//     await tts.speak(text);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(widget.categoryKey)),
//       body: GridView.builder(
//         padding: const EdgeInsets.all(16),
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2,
//           crossAxisSpacing: 16,
//           mainAxisSpacing: 16,
//         ),
//         itemCount: items.length,
//         itemBuilder: (context, index) {
//           final item = items[index];
//
//           return GestureDetector(
//             onTap: () => speak(item['label']!),
//             child: Card(
//               elevation: 4,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Image.asset(item['image']!, width: 100, height: 100),
//                   const SizedBox(height: 10),
//                   Text(item['label']!, style: const TextStyle(fontSize: 20)),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
//


// void main() {
//   runApp(const ZionsTalkingApp());
// }
//
// class ZionsTalkingApp extends StatelessWidget {
//   const ZionsTalkingApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: CategoryScreen(),
//     );
//   }
// }
//
// class CategoryScreen extends StatelessWidget {
//   const CategoryScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Zion's Talking App")),
//       body: GridView.count(
//         crossAxisCount: 2,
//         padding: const EdgeInsets.all(20),
//         crossAxisSpacing: 20,
//         mainAxisSpacing: 20,
//         children: [
//           CategoryButton(title: "Food", category: "food"),
//           CategoryButton(title: "Needs", category: "needs"),
//           CategoryButton(title: "Emotions", category: "emotions"),
//           CategoryButton(title: "Family", category: "family")
//         ],
//       ),
//     );
//   }
// }
//
// class CategoryButton extends StatelessWidget {
//   final String title;
//   final String category;
//
//   const CategoryButton({
//     super.key,
//     required this.title,
//     required this.category,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       style: ElevatedButton.styleFrom(
//         textStyle: const TextStyle(fontSize: 24),
//       ),
//       onPressed: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => SpeakScreen(category: category),
//           ),
//         );
//       },
//       child: Text(title),
//     );
//   }
// }
//
// class SpeakScreen extends StatefulWidget {
//   final String category;
//
//   const SpeakScreen({super.key, required this.category});
//
//   @override
//   State<SpeakScreen> createState() => _SpeakScreenState();
// }
//
// class _SpeakScreenState extends State<SpeakScreen> {
//   final FlutterTts tts = FlutterTts();
//
//   late List<Map<String, String>> items;
//
//   @override
//   void initState() {
//     super.initState();
//
//     if (widget.category == "food") {
//       items = [
//         {'label': 'Apple', 'image': 'assets/images/apple.png'},
//         {'label': 'Water', 'image': 'assets/images/water.png'},
//       ];
//     } else if (widget.category == "needs") {
//       items = [
//         {'label': 'Help', 'image': 'assets/images/help.png'},
//         {'label': 'Toilet', 'image': 'assets/images/toilet.png'},
//       ];
//
//     } else if (widget.category == "family") {
//       items = [
//         {'label': 'Dad', 'image': 'assets/images/daddy.png'},
//         {'label': 'Mom', 'image': 'assets/images/mommy.png'},
//         {'label': 'Sister', 'image': 'assets/images/sister.png'},
//       ];
//     }
//     else {
//       items = [
//         {'label': 'Happy', 'image': 'assets/images/happy.png'},
//         {'label': 'Sad', 'image': 'assets/images/sad.png'},
//       ];
//     }
//   }
//
//   Future<void> speak(String text) async {
//     await tts.setSpeechRate(0.5);
//     await tts.setPitch(1.0);
//     await tts.speak(text);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(widget.category.toUpperCase())),
//       body: GridView.builder(
//         padding: const EdgeInsets.all(16),
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2,
//           crossAxisSpacing: 16,
//           mainAxisSpacing: 16,
//         ),
//         itemCount: items.length,
//         itemBuilder: (context, index) {
//           final item = items[index];
//
//           return GestureDetector(
//             onTap: () => speak(item['label']!),
//             child: Card(
//               elevation: 4,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Image.asset(item['image']!, width: 100, height: 100),
//                   const SizedBox(height: 10),
//                   Text(item['label']!,
//                       style: const TextStyle(fontSize: 20)),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
//
//




































// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         // This is the theme of your application.
//         //
//         // TRY THIS: Try running your application with "flutter run". You'll see
//         // the application has a purple toolbar. Then, without quitting the app,
//         // try changing the seedColor in the colorScheme below to Colors.green
//         // and then invoke "hot reload" (save your changes or press the "hot
//         // reload" button in a Flutter-supported IDE, or press "r" if you used
//         // the command line to start the app).
//         //
//         // Notice that the counter didn't reset back to zero; the application
//         // state is not lost during the reload. To reset the state, use hot
//         // restart instead.
//         //
//         // This works for code too, not just values: Most code changes can be
//         // tested with just a hot reload.
//         colorScheme: .fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: const MyHomePage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }
//
// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});
//
//   // This widget is the home page of your application. It is stateful, meaning
//   // that it has a State object (defined below) that contains fields that affect
//   // how it looks.
//
//   // This class is the configuration for the state. It holds the values (in this
//   // case the title) provided by the parent (in this case the App widget) and
//   // used by the build method of the State. Fields in a Widget subclass are
//   // always marked "final".
//
//   final String title;
//
//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }
//
// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;
//
//   void _incrementCounter() {
//     setState(() {
//       // This call to setState tells the Flutter framework that something has
//       // changed in this State, which causes it to rerun the build method below
//       // so that the display can reflect the updated values. If we changed
//       // _counter without calling setState(), then the build method would not be
//       // called again, and so nothing would appear to happen.
//       _counter++;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // This method is rerun every time setState is called, for instance as done
//     // by the _incrementCounter method above.
//     //
//     // The Flutter framework has been optimized to make rerunning build methods
//     // fast, so that you can just rebuild anything that needs updating rather
//     // than having to individually change instances of widgets.
//     return Scaffold(
//       appBar: AppBar(
//         // TRY THIS: Try changing the color here to a specific color (to
//         // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
//         // change color while the other colors stay the same.
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         // Here we take the value from the MyHomePage object that was created by
//         // the App.build method, and use it to set our appbar title.
//         title: Text(widget.title),
//       ),
//       body: Center(
//         // Center is a layout widget. It takes a single child and positions it
//         // in the middle of the parent.
//         child: Column(
//           // Column is also a layout widget. It takes a list of children and
//           // arranges them vertically. By default, it sizes itself to fit its
//           // children horizontally, and tries to be as tall as its parent.
//           //
//           // Column has various properties to control how it sizes itself and
//           // how it positions its children. Here we use mainAxisAlignment to
//           // center the children vertically; the main axis here is the vertical
//           // axis because Columns are vertical (the cross axis would be
//           // horizontal).
//           //
//           // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
//           // action in the IDE, or press "p" in the console), to see the
//           // wireframe for each widget.
//           mainAxisAlignment: .center,
//           children: [
//             const Text('You have pushed the button this many times:'),
//             Text(
//               '$_counter',
//               style: Theme.of(context).textTheme.headlineMedium,
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }


// body: GridView.count(
//   crossAxisCount: 2,
//   padding: const EdgeInsets.all(20),
//   crossAxisSpacing: 20,
//   mainAxisSpacing: 20,
//   children: allCategories.keys
//       .map(
//         (category) => CategoryButton(
//       title: category,
//       categoryData: allCategories[category]!,
//     ),
//   )
//       .toList(),
// ),