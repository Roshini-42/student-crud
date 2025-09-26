import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Weatherapi extends StatefulWidget {
  const Weatherapi({super.key});

  @override
  State<Weatherapi> createState() => _WeatherapiState();
}

class _WeatherapiState extends State<Weatherapi> {
  TextEditingController ctrl=TextEditingController();
  late Future<Map<String, dynamic>>? futureWeather;
  Future<Map<String, dynamic>> fetchWeather(String city) async {
    const apiKey = "7308f2ef9e2ab01bf90468a60d981307";
    final res = await http.get(Uri.parse("https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric"));

    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception("City not found");
    }
  }


  @override
  void initState() {
    super.initState();
    futureWeather = null;
  }
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Center(child: Text("Weather app",style: TextStyle(fontSize: 25,fontStyle: FontStyle.italic),)),
        backgroundColor: Colors.transparent,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/cld6.jpg"),fit: BoxFit.fill),
        ),
        child: Column(
          children: [
            SizedBox(
              height: 150,
            ),
            TextField(
              controller: ctrl,
              decoration: const InputDecoration(
                labelText: "Enter City Name",
                border: OutlineInputBorder(),
              ),
              onSubmitted: (value) {
                if (value.trim().isNotEmpty) {
                  setState(() {
                    futureWeather = fetchWeather(value.trim());
                  });
                }
              },
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){
                if (ctrl.text.trim().isNotEmpty) {
                  setState(() {
                    futureWeather = fetchWeather(ctrl.text.trim());
                  });
                }
              }, child: Text("Get Weather")),
            ),
            if (futureWeather != null)
              Expanded(
                child: FutureBuilder<Map<String, dynamic>>(
                  future: futureWeather,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(
                          child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text(
                          "Error: ${snapshot.error}",
                          style: const TextStyle(color: Colors.red),
                        ),
                      );
                    } else if (snapshot.hasData) {
                      var data = snapshot.data!;
                      var cityName = data["name"];
                      var temp = data["main"]["temp"];
                      var condition = data["weather"][0]["description"];
                      return Center(
                        child: Column(
                          children: [
                            const SizedBox(height: 200),
                            Container(
                              height: 150,
                              width: 200,
                              decoration: BoxDecoration(
                                image: const DecorationImage(
                                  image: AssetImage("assets/"),
                                  fit: BoxFit.contain,
                                ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    cityName,
                                    style: const TextStyle(
                                        fontSize: 24, color: Colors.black,fontWeight:FontWeight.bold),
                                  ),
                                  Text(
                                    "$temp°C",
                                    style: const TextStyle(
                                        fontSize: 40, color: Colors.black,fontWeight:FontWeight.bold),
                                  ),
                                  Text(
                                    condition,
                                    style: const TextStyle(
                                        fontSize: 20, color: Colors.black,fontWeight:FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    } else {
                      return Container();
                    }
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}


