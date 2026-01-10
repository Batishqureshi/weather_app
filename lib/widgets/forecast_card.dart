import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import "package:provider/provider.dart";
import 'package:intl/intl.dart';
import 'package:weather_app/providers/api_provider.dart';
import 'package:weather_app/providers/theme_provider.dart';

// Card to display daily forecast in a horizontal list

class ForecastCard extends StatefulWidget {
  const ForecastCard({super.key});

  @override
  State<ForecastCard> createState() => _ForecastCardState();
}

class _ForecastCardState extends State<ForecastCard> {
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
                DateTime date = DateTime.parse("${day.date}");
                String formatted = DateFormat('MMM d').format(date);
                return Padding(
                  padding: EdgeInsets.all(screenSize.width * 0.03),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                    child: Consumer<ThemeProvider>(
                      builder: (context, themeProvider, child) {
                        return Container(
                        width: screenSize.width * 0.4,
                        padding:  EdgeInsets.only(left: 20.w,right: 20.w,top: 20.h,bottom: 20.h),
                        color: Theme.of(context).cardColor,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(formatted),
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
