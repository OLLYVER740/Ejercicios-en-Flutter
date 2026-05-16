import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Desafío BoxFit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const BoxFitDemo(),
    );
  }
}

class BoxFitDemo extends StatefulWidget {
  const BoxFitDemo({super.key});

  @override
  State<BoxFitDemo> createState() => _BoxFitDemoState();
}

class _BoxFitDemoState extends State<BoxFitDemo> {
  // Variable para controlar qué BoxFit mostrar
  int _currentFitIndex = 0;
  
  // Lista de BoxFit disponibles
  final List<BoxFit> _boxFits = [
    BoxFit.cover,
    BoxFit.contain,
    BoxFit.fill,
  ];
  
  // Nombres descriptivos
  final List<String> _fitNames = [
    'BoxFit.cover',
    'BoxFit.contain', 
    'BoxFit.fill',
  ];
  
  // Descripciones de comportamiento
  final List<String> _descriptions = [
    '📌 BoxFit.cover: La imagen cubre TODO el contenedor. Se recortan los bordes que sobresalen.\n\n✓ La imagen llena completamente el espacio\n✓ Mantiene su relación de aspecto\n✗ Se recortan partes de la imagen',
    
    '📌 BoxFit.contain: La imagen se AJUSTA COMPLETAMENTE dentro del contenedor.\n\n✓ Se ve toda la imagen completa\n✓ Mantiene su relación de aspecto\n✗ Pueden sobrar espacios vacíos (barras negras)',
    
    '📌 BoxFit.fill: La imagen se ESTIRA para llenar TODO el contenedor.\n\n✓ Llena completamente el contenedor\n✗ NO mantiene la relación de aspecto\n✗ La imagen puede verse distorsionada',
  ];

  void _nextFit() {
    setState(() {
      _currentFitIndex = (_currentFitIndex + 1) % _boxFits.length;
    });
  }

  void _previousFit() {
    setState(() {
      _currentFitIndex = (_currentFitIndex - 1 + _boxFits.length) % _boxFits.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Desafío BoxFit',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Título actual
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Text(
                _fitNames[_currentFitIndex],
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade900,
                ),
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Container con la imagen (200x200 como pide el desafío)
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                border: Border.all(
                  color: Colors.grey.shade400,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/images/yu.jpg', // Cambia por tu imagen
                  fit: _boxFits[_currentFitIndex],
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey.shade300,
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.broken_image, size: 50, color: Colors.grey),
                            SizedBox(height: 10),
                            Text('Imagen no encontrada'),
                            Text('Agrega una imagen a assets/images/'),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Explicación del comportamiento actual
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                _descriptions[_currentFitIndex],
                style: const TextStyle(fontSize: 16, height: 1.5),
                textAlign: TextAlign.center,
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Botones de navegación
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _previousFit,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Anterior'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton.icon(
                  onPressed: _nextFit,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Siguiente'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Indicador de página
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index) {
                return Container(
                  margin: const EdgeInsets.all(4),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentFitIndex == index 
                        ? Colors.blue 
                        : Colors.grey.shade300,
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}