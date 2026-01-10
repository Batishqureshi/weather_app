import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/providers/api_provider.dart';
import 'package:weather_app/providers/saved_provider.dart';

class WeatherCard extends StatelessWidget {
  const WeatherCard({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ApiProvider>(context);


    final cityName = provider.weatherData!.location.name;
    final iconUrl = provider.weatherData!.current.condition.icon;
    final region = provider.weatherData!.location.region;

    return Padding(
      padding: EdgeInsets.only(left:16.w,right: 16.w,top: 16.h),
      child: Stack(children: [
        SizedBox(
          height: 300.h,
          width: double.infinity,
          child: Card(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.r)),
            elevation: 0,
            child: Padding(
              padding: EdgeInsets.all(25.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(provider.weatherData!.current.condition.icon),
                  Text(provider.weatherData?.location.name ?? "No location",
                      style: Theme.of(context).textTheme.bodyLarge),
                  Text(
                    "${provider.weatherData?.current.tempC.toString()} °C" ,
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
        Padding(
          padding: EdgeInsets.all(28.r),
          child: Align(
              alignment: Alignment.topRight,
              child: Consumer<SavedProvider>(
                builder: (context, value, child) {
                  
                  final isSaved =
                      value.isCitySaved(cityName);
                   print("Checking $cityName|$iconUrl");
                   print("Saved: ${value.savedCities}");
                   print("isSaved: $isSaved");
                   print("region: $region");
                  return GestureDetector(
                    onTap: () {
                      if(isSaved){
                        value.removeCity(cityName);
                      }else{
                        value.addCity(cityName, iconUrl,region);
                      }
                    },
                    child: Icon(
                      isSaved ? Icons.bookmark : Icons.bookmark_border,
                      size: 24.r,
                    ),
                  );
                },
              )),
        ),
      ]),
    );
  }
}
