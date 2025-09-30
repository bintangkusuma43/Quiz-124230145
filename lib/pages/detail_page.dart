// lib/pages/detail_page.dart

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // ✅ URL Launcher
import 'package:aplikasi_review_game/models/game.dart';

class DetailPage extends StatelessWidget {
  final Game game;

  const DetailPage({super.key, required this.game});

  // Fungsi untuk meluncurkan URL Eksternal
  Future<void> _launchUrl(BuildContext context, String urlString) async {
    final Uri uri = Uri.parse(urlString);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      // Tampilkan pesan error jika gagal
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal membuka tautan: $urlString')),
      );
      throw Exception('Could not launch $urlString');
    }
  }

  // Widget pembantu untuk Chip Informasi
  Widget _buildInfoChip({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Chip(
      avatar: Icon(icon, color: Colors.white, size: 18),
      label: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 14),
      ),
      backgroundColor: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Desain Kreatif dengan SliverAppBar
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          // Header Gambar Dinamis
          SliverAppBar(
            expandedHeight: 300.0,
            floating: false,
            pinned: true,
            backgroundColor: Colors.deepPurple,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: false,
              title: Text(
                game.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  shadows: [
                    Shadow(
                      offset: Offset(1, 1),
                      blurRadius: 3.0,
                      color: Colors.black,
                    ),
                  ],
                ),
              ),
              background: Hero(
                tag: 'game-image-${game.title}',
                child: Image.network(
                  game.imageUrl,
                  fit: BoxFit.cover,
                  colorBlendMode: BlendMode.darken,
                  color: Colors.black.withOpacity(0.3), // Overlay gelap tipis
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey[800],
                    child: const Center(
                      child: Icon(
                        Icons.broken_image,
                        size: 100,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    // Developer & Genre
                    Wrap(
                      spacing: 12.0,
                      runSpacing: 10.0,
                      children: [
                        _buildInfoChip(
                          icon: Icons.person_2,
                          label: game.developer,
                          color: Colors.blueGrey,
                        ),
                        _buildInfoChip(
                          icon: Icons.videogame_asset,
                          label: game.genre,
                          color: Colors.teal,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Rating
                    Row(
                      children: [
                        Text(
                          'Weight: ${game.rating} ',
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.amber,
                          ),
                        ),
                      ],
                    ),
                    const Divider(
                      height: 36,
                      thickness: 2,
                      color: Colors.deepPurple,
                    ),

                    // Deskripsi Permainan
                    const Text(
                      'Activities',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      game.description,
                      style: const TextStyle(fontSize: 16, height: 1.5),
                      textAlign: TextAlign.justify,
                    ),
                    const Divider(
                      height: 36,
                      thickness: 2,
                      color: Colors.deepPurple,
                    ),

                    // Link Resmi (URL Launcher Action)
                    const Text(
                      'Kunjungi Situs Resmi',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.public, color: Colors.white),
                      label: Text(
                        game.officialWebsite,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurpleAccent,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () => _launchUrl(
                        context,
                        game.officialWebsite,
                      ), // ✅ Memanggil url_launcher
                    ),
                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
