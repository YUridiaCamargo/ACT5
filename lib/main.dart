import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PastelesGrid(),
    );
  }
}

class PastelesGrid extends StatelessWidget {
  // Lista organizada con los 14 elementos exactos
  final List<Map<String, String>> productos = [
    {'titulo': 'PASTEL', 'subtitulo': 'Vainilla', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/vainilla.jpg'},
    {'titulo': 'PASTEL', 'subtitulo': 'Red Velvet', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/tarta-red-velvet.jpg'},
    {'titulo': 'PASTEL', 'subtitulo': 'Fresa', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/pastelfresa.png'},
    {'titulo': 'GALLETA', 'subtitulo': 'Red Velvet', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/gredvelvet.jpg'},
    {'titulo': 'GALLETA', 'subtitulo': 'Mixtas', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/galletas.png'},
    {'titulo': 'GALLETA', 'subtitulo': 'Avena', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/galletas%20avena.webp'},
    {'titulo': 'GALLETA', 'subtitulo': 'Mantequilla', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/galletamantequilla.jpg'},
    {'titulo': 'PASTEL', 'subtitulo': 'Chocolate', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/choccoo.jpg'},
    {'titulo': 'PASTEL', 'subtitulo': 'Ferrero', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/ferrero.jpg'},
    {'titulo': 'PASTEL', 'subtitulo': 'Nutella', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/Pastelnutella1.png'},
    {'titulo': 'CUPCAKE', 'subtitulo': 'Fresa', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/C066015D-A458-4E5D-B2A8-3078A5E1C2D7_L0_001-1_3_2026%2C%207_10_54%20p.m..jpg'},
    {'titulo': 'CUPCAKE', 'subtitulo': 'Frutos', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/4CF78194-4907-45E8-B9B2-99AC8D386056_L0_001-1_3_2026%2C%207_10_54%20p.m..jpg'},
    {'titulo': 'CUPCAKE', 'subtitulo': 'Cajeta', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/19F6A6A9-1486-4C8B-8F2C-6741BBE92100_L0_001-1_3_2026%2C%207_10_55%20p.m..jpg'},
    {'titulo': 'CUPCAKE', 'subtitulo': 'Red Velvet', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/151FD419-821B-4BC9-ACF1-D0B6C148D903_L0_001-1_3_2026%2C%207_10_55%20p.m..jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF5145F5),
        leading: const Icon(Icons.arrow_back, color: Colors.white),
        title: const Text('PASTELES Y GALLETAS', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 Columnas
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 0.7, // 7 Filas (ajustado por la cantidad de items)
        ),
        itemCount: productos.length,
        itemBuilder: (context, index) {
          // IMPORTANTE: Decodificamos y re-codificamos la URL para que acepte los caracteres especiales de tus archivos
          final String link = Uri.decodeFull(productos[index]['url']!);
          final String finalUrl = Uri.encodeFull(link);

          return Container(
            decoration: BoxDecoration(
              color: const Color(0xFFE29393),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: Image.network(
                        finalUrl,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        // Si la imagen falla, mostrar un icono de error
                        errorBuilder: (context, error, stackTrace) => 
                          const Icon(Icons.broken_image, size: 50, color: Colors.white),
                      ),
                    ),
                  ),
                ),
                Text(productos[index]['titulo']!, 
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(productos[index]['subtitulo']!, 
                  style: const TextStyle(fontSize: 12)),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.star, size: 16),
                      Icon(Icons.star, size: 16),
                      Icon(Icons.star, size: 16),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}