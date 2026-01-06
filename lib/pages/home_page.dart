import 'package:flutter/material.dart';
import "package:provider/provider.dart";
import 'package:weather_app/providers/api_provider.dart';
import 'package:weather_app/providers/theme_provider.dart';
import 'package:weather_app/widgets/forecast_card.dart';
import 'package:weather_app/widgets/highlights_tile.dart';
import 'package:weather_app/widgets/weather_card.dart';

class HomePage extends StatefulWidget {

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late ApiProvider provider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    provider = Provider.of<ApiProvider>(context, listen: false);

    

    provider.getData(provider.selectedCity);
    provider.getForecastData(provider.selectedCity);
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ApiProvider>(context);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          "Aurora",
        ),
        actions: [
          Consumer<ThemeProvider>(
            builder: (context, value, child) {
              return Switch(
                activeColor: Colors.blueGrey,
                value: value.isDarkMode,
                onChanged: (val) {
                  value.toggleTheme();
                },
              );
            },
          )
        ],
      ),
      body: provider.isLoaded && provider.isFcDataLoaded
          ? SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                children: [
                  const WeatherCard(),
                  const Text("Forecast"),
                  ForecastCard(),
                  const Text("Today's Highlights"),
                  HighlightsTile(),
                ],
              ),
            )
          : const Center(
              child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("Loading, Please Wait......."),
                CircularProgressIndicator(
                  color: Colors.blueGrey,
                )
              ],
            )),
    );
  }
}
