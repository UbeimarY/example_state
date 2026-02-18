import 'package:flutter/material.dart';

void main() {
  runApp(const ColorMixerApp());
}

class ColorMixerApp extends StatelessWidget {
  const ColorMixerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mezclador de Colores',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const ColorMixerScreen(),
    );
  }
}

class ColorMixerScreen extends StatefulWidget {
  const ColorMixerScreen({super.key});

  @override
  State<ColorMixerScreen> createState() => _ColorMixerScreenState();
}

class _ColorMixerScreenState extends State<ColorMixerScreen> {
  double _red = 0.0;
  double _green = 0.0;
  double _blue = 0.0;

  void _resetColor() {
    setState(() {
      _red = 0.0;
      _green = 0.0;
      _blue = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Calculamos el color actual basado en el estado
    Color currentColor = Color.fromRGBO(
      _red.toInt(),
      _green.toInt(),
      _blue.toInt(),
      1.0,
    );

    Color textColor = currentColor.computeLuminance() > 0.5 ? Colors.black : Colors.white;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mezclador de Colores'),
        backgroundColor: currentColor,
        foregroundColor: textColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
  
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: currentColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Color Resultante',
                        style: TextStyle(
                          fontSize: 18,
                          color: textColor.withOpacity(0.8),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'RGB(${_red.toInt()}, ${_green.toInt()}, ${_blue.toInt()})',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            
            _buildSlider(
              label: 'ROJO', 
              color: Colors.red, 
              value: _red, 
              onChanged: (v) => setState(() => _red = v)
            ),
            _buildSlider(
              label: 'VERDE', 
              color: Colors.green, 
              value: _green, 
              onChanged: (v) => setState(() => _green = v)
            ),
            _buildSlider(
              label: 'AZUL', 
              color: Colors.blue, 
              value: _blue, 
              onChanged: (v) => setState(() => _blue = v)
            ),
            
            const SizedBox(height: 24),
            
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _resetColor,
                icon: const Icon(Icons.refresh),
                label: const Text('Reiniciar Mezcla'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[200],
                  foregroundColor: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlider({
    required String label,
    required Color color,
    required double value,
    required ValueChanged<double> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          SizedBox(
            width: 60,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
          Expanded(
            child: Slider(
              value: value,
              min: 0,
              max: 255,
              activeColor: color,
              onChanged: onChanged,
            ),
          ),
          SizedBox(
            width: 40,
            child: Text(
              value.toInt().toString(),
              style: const TextStyle(fontWeight: FontWeight.bold),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
