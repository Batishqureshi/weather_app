import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import "package:provider/provider.dart";
import 'package:weather_app/models/forecast_model.dart';
import 'package:weather_app/providers/api_provider.dart';
import 'package:weather_app/providers/theme_provider.dart';

// Card to display daily forecast in a horizontal list

class ForecastCard extends StatelessWidget {
  ForecastCard({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final provider = Provider.of<ApiProvider>(context);

    final forecastDays = provider.foreCastData?.forecast.forecastday;

    return provider.isFcDataLoaded
        ? SizedBox(
            height: screenSize.height * 0.2,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: forecastDays!.length,
              itemBuilder: (context, index) {
                final day = forecastDays[index];
                return Padding(
                  padding: EdgeInsets.all(screenSize.width * 0.03),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                    child: Consumer<ThemeProvider>(
                      builder: (context, themeProvider, child) {
                        return Container(
                        width: screenSize.width * 0.4,
                        padding: EdgeInsets.all(20),
                        color: Theme.of(context).cardColor,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(''),
                            Text('${day.day.avgtempC} °C'),
                          ],
                        ),
                      );
                      },
                    
                    ),
                  ),
                );
              },
            ),
          )
        : const Center(
            child: CircularProgressIndicator(),
          );
  }
}
