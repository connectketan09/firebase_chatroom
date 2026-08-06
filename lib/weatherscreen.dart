import 'package:flutter/material.dart';
import 'weatherservice.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final WeatherService weatherService = WeatherService();
  final TextEditingController cityController =
      TextEditingController(text: "Mumbai");

  Map<String, dynamic>? weatherData;
  bool isLoading = false;
  String errorMessage = "";

  @override
  void initState() {
    super.initState();
    fetchWeather();
  }

  Future<void> fetchWeather() async {
    setState(() {
      isLoading = true;
      errorMessage = "";
    });

    try {
      final data = await weatherService.getWeather(cityController.text);

      setState(() {
        weatherData = data;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Failed to load weather";
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather App"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: cityController,
              decoration: InputDecoration(
                hintText: "Enter City",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: IconButton(
                  onPressed: fetchWeather,
                  icon: const Icon(Icons.search),
                ),
              ),
            ),
            const SizedBox(height: 20),
                        if (isLoading)
              const Center(
                child: CircularProgressIndicator(),
              )
            else if (errorMessage.isNotEmpty)
              Column(
                children: [
                  Text(
                    errorMessage,
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: fetchWeather,
                    child: const Text("Retry"),
                  ),
                ],
              )
            else if (weatherData != null)
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        weatherData!["location"]["name"],
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Image.network(
                        "https:${weatherData!["current"]["condition"]["icon"]}",
                        height: 80,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "${weatherData!["current"]["temp_c"]} °C",
                        style: const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        weatherData!["current"]["condition"]["text"],
                        style: const TextStyle(fontSize: 22),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Humidity : ${weatherData!["current"]["humidity"]}%",
                        style: const TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}