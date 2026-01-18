import 'package:flutter/material.dart';

class CreateScreen extends StatelessWidget {
  const CreateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Camera view style
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.close, color: Colors.white),
                  const Text("Create", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  const Text("Next", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
            ),
            const Spacer(),
            // Mock camera grid
            Expanded(
              flex: 4,
              child: GridView.builder(
                padding: const EdgeInsets.all(2),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 2,
                  mainAxisSpacing: 2,
                ),
                itemCount: 20,
                itemBuilder: (context, index) {
                   return Container(color: Colors.grey[800]); 
                },
              ),
            ),
            // Bottom Controls
            Container(
              height: 100, 
              color: Colors.black,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                   Icon(Icons.photo_library, color: Colors.white),
                   Container(
                     width: 60, height: 60,
                     decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                   ),
                   Icon(Icons.flip_camera_ios, color: Colors.white),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
