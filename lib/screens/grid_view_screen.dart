import 'package:flutter/material.dart';

class GridViewScreen extends StatelessWidget {
  // ── Original data list preserved exactly ────────────────────────────────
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
  // ────────────────────────────────────────────────────────────────────────

  GridViewScreen({super.key});

  // Subtle per-card accent colors (one per item, cycles if list grows)
  static const List<Color> _cardAccents = [
    Color(0xFF4F7FFA),
    Color(0xFF10B981),
    Color(0xFFF59E0B),
    Color(0xFFEF4444),
    Color(0xFF8B5CF6),
    Color(0xFF06B6D4),
    Color(0xFFF97316),
    Color(0xFF6366F1),
    Color(0xFF43C6AC),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: _buildAppBar(context),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                itemCount: items.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.92,
                ),
                itemBuilder: (context, index) {
                  return _GridCard(
                    name: items[index]['name']!,
                    imageUrl: items[index]['image']!,
                    accentColor: _cardAccents[index % _cardAccents.length],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF1A2340),
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      title: const Text(
        'Grid View',
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 18,
          color: Colors.white,
        ),
      ),
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
            size: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'All Items',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1A2340),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFEEF2FF),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '${items.length} items',
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF4F7FFA),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _GridCard extends StatelessWidget {
  final String name;
  final String imageUrl;
  final Color accentColor;

  const _GridCard({
    required this.name,
    required this.imageUrl,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          splashColor: accentColor.withOpacity(0.1),
          highlightColor: accentColor.withOpacity(0.05),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.contain,
                      color: accentColor,
                      colorBlendMode: BlendMode.srcIn,
                      errorBuilder: (context, error, stackTrace) => Icon(
                        Icons.broken_image_rounded,
                        color: accentColor,
                        size: 24,
                      ),
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: accentColor,
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                  : null,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF374151),
                    letterSpacing: 0.1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
