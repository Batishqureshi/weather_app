import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/providers/api_provider.dart';
import 'package:weather_app/providers/theme_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HighlightsTile extends StatelessWidget {
  const HighlightsTile({super.key});

  @override
  Widget build(BuildContext context) {
    final apiProvider = Provider.of<ApiProvider>(context);

    // Null check Operator used on a null value
    final today = apiProvider.foreCastData!.forecast.forecastday.first;
    final feelsLike = apiProvider.foreCastData!.current.feelslikeC;

    final highlightsList = [
      "Feels Like: ${feelsLike.toString()}°C",
      "Max Temerature: ${today.day.maxtempC.toString()}°C",
      "Min Temperature: ${today.day.mintempC.toString()}°C",
      "Sunrise: ${today.astro.sunrise.toString()}",
      "Sunset: ${today.astro.sunset.toString()}",
    ];

    return ListView.builder(
      shrinkWrap: true,
      itemCount: highlightsList.length,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Padding(
          padding:  EdgeInsets.all(8.w),
          child: Consumer<ThemeProvider>(
            builder: (context, themeprovider, child) {
              return ListTile(
              leading: Text(
                highlightsList[index],
                style:
                    Theme.of(context).listTileTheme.leadingAndTrailingTextStyle,
              ),
              shape:  RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(20.r))),
              tileColor: Theme.of(context).cardColor,
            );
            },
            
          ),
        );
      },
    );
  }
}
