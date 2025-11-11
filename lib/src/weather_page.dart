import 'package:flutter/material.dart';
import 'weather_service.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final _controller = TextEditingController();
  final _service = WeatherService();

  Map<String, dynamic>? _data;
  String? _error;
  bool _loading = false;

  void _getWeather() async {
    setState(() {
      _loading = true;
      _error = null;
      _data = null;
    });

    try {
      final result = await _service.fetchWeather(_controller.text);
      setState(() => _data = result);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Clima actual')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Ciudad',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _loading ? null : _getWeather,
              child: const Text('Consultar'),
            ),
            const SizedBox(height: 24),
            if (_loading)
              const CircularProgressIndicator()
            else if (_error != null)
              Text(_error!, style: const TextStyle(color: Colors.red))
            else if (_data != null)
              _buildWeatherCard(_data!)
            else
              const Text('Ingresa una ciudad para consultar el clima.'),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherCard(Map<String, dynamic> data) {
    final city = data['name'];
    final temp = data['main']['temp'];
    final desc = data['weather'][0]['description'];

    return Card(
      child: ListTile(
        title: Text('$city: ${temp.toString()} °C'),
        subtitle: Text(desc),
      ),
    );
  }
}
