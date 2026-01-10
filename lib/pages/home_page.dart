import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
                  Padding(
                    padding:  EdgeInsets.only(left: 16.w,right: 16.w,top: 16.w,bottom: 16.w),
                    child: const Text("Forecast"),
                  ),
                  ForecastCard(),
                  Padding(
                    padding: EdgeInsets.only(left: 16.w,right: 16.w,top: 16.w,bottom: 16.w),
                    child: const Text("Today's Highlights"),
                  ),
                  const HighlightsTile(),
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
