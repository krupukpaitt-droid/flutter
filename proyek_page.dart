import 'package:flutter/material.dart';

class ProyekPage extends StatelessWidget {
  const ProyekPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produk Unggulan')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.8,
          children: [
            _buildProjectCard(
              'Template Canva Premium',
              '50+ template siap edit',
              Icons.palette,
            ),
            _buildProjectCard(
              'Digital Planner',
              'PDF interaktif untuk iPad',
              Icons.calendar_today,
            ),
            _buildProjectCard(
              'Aset Desain (PNG/SVG)',
              'Ikon & ilustrasi siap pakai',
              Icons.image,
            ),
            _buildProjectCard(
              'E-book Panduan',
              'Strategi jual produk digital',
              Icons.menu_book,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectCard(String title, String desc, IconData icon) {
    return Card(
      color: Colors.grey[850],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 32, color: Colors.purple),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 16,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Text(
              desc,
              style: TextStyle(color: Colors.grey[400], fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}