import 'package:flutter/material.dart';

class GridViewScreen extends StatelessWidget {
  GridViewScreen({super.key});

  final List<Map<String, String>> items = [
    {
      'name': 'Home',
      'image': 'https://cdn-icons-png.flaticon.com/512/25/25694.png',
    },

    {
      'name': 'Person',
      'image': 'https://cdn-icons-png.flaticon.com/512/1077/1077012.png',
    },

    {
      'name': 'Phone',
      'image': 'https://cdn-icons-png.flaticon.com/512/15/15874.png',
    },

    {
      'name': 'Email',
      'image': 'https://cdn-icons-png.flaticon.com/512/561/561127.png',
    },

    {
      'name': 'Camera',
      'image': 'https://cdn-icons-png.flaticon.com/512/685/685655.png',
    },

    {
      'name': 'Shopping',
      'image': 'https://cdn-icons-png.flaticon.com/512/1170/1170678.png',
    },

    {
      'name': 'Music',
      'image': 'https://cdn-icons-png.flaticon.com/512/727/727245.png',
    },

    {
      'name': 'Settings',
      'image': 'https://cdn-icons-png.flaticon.com/512/2099/2099058.png',
    },

    {
      'name': 'Location',
      'image': 'https://cdn-icons-png.flaticon.com/512/684/684908.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: AppBar(
        title: const Text(
          'Grid View Screen',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF00BFA5),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Padding(
        padding: const EdgeInsets.all(10),

        child: GridView.builder(
          itemCount: items.length,

          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),

          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFB2EBE0), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00BFA5).withOpacity(0.08),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Image.network(
                    items[index]['image']!,
                    height: 50,
                    width: 50,
                    color: const Color(0xFF00897B),
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.broken_image,
                        color: Color(0xFF00BFA5),
                        size: 40,
                      );
                    },
                  ),

                  const SizedBox(height: 10),

                  Text(
                    items[index]['name']!,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF00695C),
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
