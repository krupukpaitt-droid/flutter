import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Saya')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Tentang Saya',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Saya adalah penjual produk digital yang berfokus pada kualitas dan kebutuhan pelanggan. '
                'Produk saya mencakup template Canva, aset desain (PNG/SVG), digital planner, e-book, '
                'dan layanan kustomisasi.',
                style: TextStyle(color: Colors.grey[400], height: 1.6),
              ),
              const SizedBox(height: 24),
              const Text(
                'Pengalaman',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              _buildExperienceItem('2023–2024', 'Pengembang Produk Digital'),
              const SizedBox(height: 12),
              _buildExperienceItem('2024–2025', 'Desainer Grafis Freelance'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExperienceItem(String period, String title) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 6,
          height: 30,
          margin: const EdgeInsets.only(right: 12),
          decoration: BoxDecoration(
            color: Colors.purple,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                period,
                style: const TextStyle(color: Colors.purple, fontWeight: FontWeight.bold),
              ),
              Text(title, style: const TextStyle(color: Colors.white, fontSize: 16)),
            ],
          ),
        ),
      ],
    );
  }
}