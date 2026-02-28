// lib/speak_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'main.dart'; // to access allCategories

class SpeakScreen extends StatefulWidget {
  final String categoryKey;

  const SpeakScreen({super.key, required this.categoryKey});

  @override
  State<SpeakScreen> createState() => _SpeakScreenState();
}

class _SpeakScreenState extends State<SpeakScreen> {
  final FlutterTts tts = FlutterTts();
  late List<Map<String, String>> items;
  late Color categoryColor;

  @override
  void initState() {
    super.initState();

    // Extract the category data from the new structure
    final categoryData = allCategories[widget.categoryKey]!;

    // Color for the grid background or cards
    categoryColor = categoryData['color'] as Color;

    // Get the list of items
    items = List<Map<String, String>>.from(categoryData['items'] ?? []);
  }

  Future<void> speak(String text) async {
    await tts.setPitch(1.0);
    await tts.setSpeechRate(0.5);
    await tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryKey),
        backgroundColor: categoryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,      // 2 items per row
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1,    // square cells
          ),
          itemBuilder: (context, index) {
            final item = items[index];
            return GestureDetector(
              onTap: () => speak(item['label']!),
              child: Card(
                color: categoryColor.withOpacity(0.8),
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.hardEdge,
                child: Stack(
                  children: [
                    // Image fills the cell
                    Positioned.fill(
                      child: Image.asset(
                        item['image']!,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Label overlay at bottom
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        color: Colors.black54,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 4),
                        child: Text(
                          item['label']!,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}






















// import 'package:flutter/material.dart';
// import 'package:flutter_tts/flutter_tts.dart';
// import 'main.dart'; // Access allCategories
//
// class WordItem {
//   final String label;
//   final String imagePath;
//
//   WordItem({
//     required this.label,
//     required this.imagePath,
//   });
// }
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
//
//   // late List<Map<String, String>> items;
//   late List<WordItem> items;
//   List<WordItem> sentence = [];
//
//   @override
//   void initState() {
//     super.initState();
//     // Dynamically get items from the category map
//     // items = allCategories[widget.categoryKey] ?? [];
//     items = (allCategories[widget.categoryKey] ?? [])
//         .map((item) =>
//         WordItem(
//           label: item['label']!,
//           imagePath: item['image']!,
//         ))
//         .toList();
//   }
//
//   Future<void> speakWord(String text) async {
//     await tts.stop();
//     await tts.setPitch(1.0);
//     await tts.setSpeechRate(0.5);
//     await tts.speak(text);
//   }
//
//   Future<void> speak(String text) async {
//     await tts.setPitch(1.0);
//     await tts.setSpeechRate(0.5);
//     await tts.speak(text);
//   }
//
//   // void addToSentence(WordItem item) {
//   //   setState(() {
//   //     sentence.add(item);
//   //   });
//   // }
//
//   void addToSentence(WordItem item) {
//     setState(() {
//       sentence.add(item);
//     });
//
//     // Speak immediately when tapped
//     speakWord(item.label);
//   }
//
//   void clearSentence() {
//     setState(() {
//       sentence.clear();
//     });
//   }
//
//   // Future<void> speakSentence() async {
//   //   if (sentence.isEmpty) return;
//   //
//   //   String fullSentence =
//   //   sentence.map((item) => item.label).join(" ");
//   //
//   //   await tts.setPitch(1.0);
//   //   await tts.setSpeechRate(0.5);
//   //   await tts.speak(fullSentence);
//   // }
//
//   Future<void> speakSentence() async {
//     if (sentence.isEmpty) return;
//
//     await tts.stop(); // prevents overlap
//
//     String fullSentence =
//     sentence.map((item) => item.label).join(" ");
//
//     await tts.setPitch(1.0);
//     await tts.setSpeechRate(0.5);
//     await tts.speak(fullSentence);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(widget.categoryKey)),
//       body: Column(
//         children: [
//
//           /// ---------------------
//           /// SENTENCE BAR
//           /// ---------------------
//           Container(
//             height: 110,
//             padding: const EdgeInsets.all(8),
//             color: Colors.grey[200],
//             child: Row(
//               children: [
//
//                 /// Sentence Words
//                 Expanded(
//                   child: ListView(
//                     scrollDirection: Axis.horizontal,
//                     children: sentence.map((item) {
//                       return Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 6),
//                         child: Chip(
//                           label: Text(
//                             item.label,
//                             style: const TextStyle(fontSize: 18),
//                           ),
//                         ),
//                       );
//                     }).toList(),
//                   ),
//                 ),
//
//                 /// Speak Button
//                 IconButton(
//                   icon: const Icon(Icons.volume_up, size: 32),
//                   onPressed: speakSentence,
//                 ),
//
//                 /// Clear Button
//                 IconButton(
//                   icon: const Icon(Icons.clear, size: 32),
//                   onPressed: clearSentence,
//                 ),
//               ],
//             ),
//           ),
//
//           const Divider(height: 1),
//
//           /// ---------------------
//           /// GRID
//           /// ---------------------
//           Expanded(
//             child: GridView.builder(
//               padding: const EdgeInsets.all(16),
//               gridDelegate:
//               const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 16,
//                 mainAxisSpacing: 16,
//                 childAspectRatio: 1,
//               ),
//               itemCount: items.length,
//               itemBuilder: (context, index) {
//                 final item = items[index];
//
//                 return GestureDetector(
//                   onTap: () => addToSentence(item),
//                   child: Card(
//                     clipBehavior: Clip.hardEdge,
//                     elevation: 4,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Stack(
//                       children: [
//                         Positioned.fill(
//                           child: Image.asset(
//                             item.imagePath,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                         Positioned(
//                           bottom: 0,
//                           left: 0,
//                           right: 0,
//                           child: Container(
//                             color: Colors.black54,
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 6, vertical: 4),
//                             child: Text(
//                               item.label,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               textAlign: TextAlign.center,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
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
//               clipBehavior: Clip.hardEdge,
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Stack(
//                 children: [
//                   // Image fills the entire cell
//                   Positioned.fill(
//                     child: Image.asset(
//                       item['image']!,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   // Label overlay at the bottom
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