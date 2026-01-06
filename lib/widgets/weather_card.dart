import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/providers/api_provider.dart';

class WeatherCard extends StatelessWidget {
  const WeatherCard({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ApiProvider>(context);

    return Padding(
      padding: const EdgeInsets.all(15),
      child: Stack(children: [
        Container(  
          height: 300.h,
          width: double.infinity,
          child: Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
            elevation: 0,
            child: Padding(
              padding:  EdgeInsets.all(25.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(provider.weatherData!.current.condition.icon),
                  Text(provider.weatherData?.location.name ?? "No location",
                      style: Theme.of(context).textTheme.bodyLarge),
                  Text(
                    "${provider.weatherData?.current.tempC.toString()} °C" ??
                        "No temperature data",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Text(
                    provider.weatherData?.current.condition.text.toString() ??
                        "No temperature data",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
